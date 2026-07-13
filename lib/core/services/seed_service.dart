import 'package:drift/drift.dart';

import '../constants/app_constants.dart';
import '../constants/enums.dart';
import '../database/app_database.dart';
import '../utils/billing_calculator.dart';
import '../utils/formatters.dart';
import '../utils/id_generator.dart';
import 'password_service.dart';

/// Seeds a brand-new database with the default hostel configuration and a set
/// of realistic sample data so the app is immediately usable and every screen
/// has real records to display.
///
/// Idempotent: it only runs when the settings table is empty.
class SeedService {
  SeedService(this._db);

  final AppDatabase _db;

  Future<void> seedIfEmpty() async {
    final existing = await _db.settingsDao.getSettings();
    if (existing != null) return;
    await _seedSettings();
    await _seedAdminUser();
    await _seedRooms();
    await _seedStudents();
    await _seedBillingAndPayments();
    await _seedExpenses();
  }

  Future<void> _seedSettings() async {
    await _db.settingsDao.insertSettings(
      AppSettingsCompanion.insert(
        hostelName: AppConstants.defaultHostelName,
        defaultRent: const Value(AppConstants.defaultRent),
        defaultFoodFee: const Value(AppConstants.defaultFoodFee),
        receiptPrefix: const Value(AppConstants.defaultReceiptPrefix),
        currencySymbol: const Value(AppConstants.defaultCurrencySymbol),
        systemVersion: const Value(AppConstants.systemVersion),
      ),
    );
  }

  Future<void> _seedAdminUser() async {
    final salt = PasswordService.generateSalt();
    await _db.staffDao.createUser(
      StaffUsersCompanion.insert(
        name: 'System Administrator',
        username: 'admin',
        passwordHash: PasswordService.hash('admin123', salt),
        salt: salt,
        email: const Value('admin@friends3hostel.local'),
        role: const Value(UserRole.superAdmin),
        status: const Value(UserStatus.active),
      ),
    );
  }

  Future<void> _seedRooms() async {
    // B1..B23 in the Basement section, alternating 2- and 3-bed capacity.
    for (var i = 1; i <= 23; i++) {
      final beds = i % 3 == 0 ? 3 : 2;
      await _db.roomsDao.createRoom(
        RoomsCompanion.insert(
          roomNo: 'B$i',
          floorSection: const Value('Basement'),
          totalBeds: Value(beds),
        ),
      );
    }
  }

  static const List<String> _names = [
    'Ahmed Raza',
    'Bilal Hussain',
    'Usman Khan',
    'Hamza Tariq',
    'Fahad Iqbal',
    'Zeeshan Ali',
    'Saad Mehmood',
    'Kashif Nawaz',
    'Adnan Sheikh',
    'Waleed Ashraf',
    'Umair Farooq',
    'Danish Javed',
    'Rizwan Aslam',
    'Noman Butt',
    'Talha Siddiqui',
    'Junaid Akhtar',
    'Faisal Mahmood',
    'Shahzaib Malik',
    'Imran Qureshi',
    'Asad Chaudhry',
  ];

  Future<void> _seedStudents() async {
    final rooms = await _db.roomsDao.getAll();
    var roomIndex = 0;
    var bedInRoom = 1;

    for (var i = 0; i < _names.length; i++) {
      final number = i + 1;
      // Distribute students across rooms/beds without exceeding capacity.
      var room = rooms[roomIndex % rooms.length];
      if (bedInRoom > room.totalBeds) {
        roomIndex++;
        bedInRoom = 1;
        room = rooms[roomIndex % rooms.length];
      }

      final status = switch (number) {
        19 => StudentStatus.pending,
        20 => StudentStatus.left,
        _ => StudentStatus.active,
      };

      await _db.studentsDao.createStudent(
        StudentsCompanion.insert(
          studentId: IdGenerator.student(number),
          name: _names[i],
          fatherName: Value('Muhammad ${_names[i].split(' ').last}'),
          cnic: Value('35202-${1000000 + number}-${number % 9 + 1}'),
          contact: Value('0300-${1000000 + number}'),
          guardianContact: Value('0321-${2000000 + number}'),
          address: const Value('Lahore, Punjab'),
          roomNo: Value(room.roomNo),
          bedNo: Value('$bedInRoom'),
          joiningDate: Value(DateTime(2026, 1, 1).add(Duration(days: number))),
          leavingDate:
              status == StudentStatus.left ? Value(DateTime(2026, 6, 15)) : const Value.absent(),
          status: Value(status),
          monthlyRent: const Value(AppConstants.defaultRent),
          foodFee: const Value(AppConstants.defaultFoodFee),
          securityDeposit: const Value(AppConstants.defaultRent),
          securityDepositStatus: Value(
            status == StudentStatus.active
                ? DepositStatus.paid
                : DepositStatus.pending,
          ),
        ),
      );
      bedInRoom++;
    }
  }

  Future<void> _seedBillingAndPayments() async {
    final month = DateUtilsX.currentMonth();
    final settings = await _db.settingsDao.getSettings();
    final prefix = settings?.receiptPrefix ?? AppConstants.defaultReceiptPrefix;
    final students = await _db.studentsDao.watchByStatus(StudentStatus.active).first;

    // Generate current-month bills for the first six active students so the
    // billing and dashboard screens have real data to work with.
    final billed = students.take(6).toList();
    for (var i = 0; i < billed.length; i++) {
      final s = billed[i];
      final total = BillingCalculator.totalBill(
        rent: s.monthlyRent,
        food: s.foodFee,
        others: 0,
        previousBalance: 0,
        discount: 0,
      );
      await _db.billingDao.createBill(
        MonthlyBillsCompanion.insert(
          billingId: IdGenerator.bill(month, i + 1),
          month: month,
          studentId: s.studentId,
          studentNameSnapshot: s.name,
          roomNoSnapshot: Value(s.roomNo),
          rent: Value(s.monthlyRent),
          food: Value(s.foodFee),
          totalBill: Value(total),
          remaining: Value(total),
          slipNo: Value(IdGenerator.slip(month, i + 1)),
          paymentStatus: const Value(PaymentStatus.unpaid),
        ),
      );
    }

    // Record a sample full payment for the first student, then recompute its
    // bill so received/remaining/status stay consistent.
    if (billed.isNotEmpty) {
      final s = billed.first;
      final bill = await _db.billingDao.findForStudentMonth(s.studentId, month);
      if (bill != null) {
        final amount = bill.totalBill;
        await _db.paymentsDao.createPayment(
          PaymentsCompanion.insert(
            paymentId: IdGenerator.payment(1),
            studentId: s.studentId,
            studentNameSnapshot: s.name,
            month: month,
            amountPaid: amount,
            receiptNo: IdGenerator.receipt(prefix, month, 1),
            paymentMethod: const Value(PaymentMethod.cash),
            receivedBy: const Value('System Administrator'),
          ),
        );
        await _db.billingDao.writeBill(
          bill.id,
          MonthlyBillsCompanion(
            received: Value(amount),
            remaining: Value(BillingCalculator.remaining(bill.totalBill, amount)),
            paymentStatus:
                Value(BillingCalculator.status(bill.totalBill, amount)),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }
    }
  }

  Future<void> _seedExpenses() async {
    final now = DateTime.now();
    final samples = <(String, double)>[
      ('Electricity', 18500),
      ('Gas', 6200),
      ('Internet', 4500),
      ('Food/Kitchen', 42000),
      ('Maintenance', 8000),
    ];
    for (var i = 0; i < samples.length; i++) {
      final (category, amount) = samples[i];
      await _db.expensesDao.createExpense(
        ExpensesCompanion.insert(
          expenseId: IdGenerator.expense(i + 1),
          category: category,
          amount: amount,
          date: Value(DateTime(now.year, now.month, i + 2)),
          description: Value('$category bill for ${Formatters.monthLong(now)}'),
          paidBy: const Value('System Administrator'),
        ),
      );
    }
  }
}
