import 'package:drift/drift.dart';

import '../constants/app_constants.dart';
import '../constants/enums.dart';
import '../database/app_database.dart';
import '../utils/billing_calculator.dart';
import '../utils/formatters.dart';
import '../utils/id_generator.dart';
import 'hostel2_admissions.dart';
import 'password_service.dart';
import 'sep_2026_hand_marked_paid.dart';
import 'sep_2026_ledger.dart';

/// Seeds settings, staff accounts, and the September 2026 hostel ledger.
///
/// [seedIfEmpty] only runs when the settings table is empty.
/// [seedHostelLedgerIfEmpty] only runs when there are no rooms yet. A schema
/// v7 upgrade clears hostel rows first so this loads the full ledger.
class SeedService {
  SeedService(this._db);

  final AppDatabase _db;

  Future<void> seedIfEmpty() async {
    final existing = await _db.settingsDao.getSettings();
    if (existing != null) return;
    await _seedSettings();
    await _seedAdminUser();
    await ensureSuperAdmin();
  }

  /// Loads rooms, students, and unpaid September 2026 bills when the hostel
  /// tables are empty. Safe to call on every launch.
  Future<void> seedHostelLedgerIfEmpty() async {
    if (await _db.roomsDao.countAll() > 0) return;
    await _seedSeptemberLedger();
  }

  /// Applies FRIEND'S BOYS Hostel-II identity and the 14-student admission list.
  /// Updates matching ledger rows and inserts anyone new. Safe to call every launch.
  Future<void> seedHostel2Admissions() => _db.seedHostel2Admissions();

  /// Marks printed-ledger "Paid" ticks for September 2026. Adds missing
  /// occupants when the sheet listed a new entry. Safe to call every launch.
  Future<int> applySep2026HandMarkedPaid() =>
      Sep2026HandMarkedPaid.apply(_db);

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
        username: AppConstants.defaultAdminUsername,
        passwordHash: PasswordService.hash(
          AppConstants.defaultAdminPassword,
          salt,
        ),
        salt: salt,
        email: const Value('admin@friends3hostel.local'),
        role: const Value(UserRole.superAdmin),
        status: const Value(UserStatus.active),
      ),
    );
  }

  /// New students should not pick up a hostel-wide deposit. Safe every launch.
  Future<void> clearDefaultSecurityDeposit() async {
    final settings = await _db.settingsDao.getSettings();
    if (settings == null || settings.defaultSecurityDeposit == 0) return;
    await _db.settingsDao.updateSettings(
      settings.id,
      AppSettingsCompanion(
        defaultSecurityDeposit: const Value(0),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Creates the super admin if it is missing. Safe to call on every launch
  /// so an already-seeded database still gets the account.
  Future<void> ensureSuperAdmin() async {
    final username = AppConstants.superAdminUsername;
    final existing =
        await _db.staffDao.findByUsername(username) ??
        await _db.staffDao.findByEmail(AppConstants.superAdminEmail);
    if (existing != null) return;
    final salt = PasswordService.generateSalt();
    await _db.staffDao.createUser(
      StaffUsersCompanion.insert(
        name: AppConstants.superAdminName,
        username: username,
        passwordHash: PasswordService.hash(
          AppConstants.superAdminPassword,
          salt,
        ),
        salt: salt,
        email: const Value(AppConstants.superAdminEmail),
        role: const Value(UserRole.superAdmin),
        status: const Value(UserStatus.active),
      ),
    );
  }

  Future<void> _seedSeptemberLedger() async {
    final month = DateUtilsX.firstOfMonth(Sep2026Ledger.month);
    final joining = month;
    var paymentSeq = 0;

    await _db.transaction(() async {
      for (final room in Sep2026Ledger.rooms) {
        await _db.roomsDao.createRoom(
          RoomsCompanion.insert(
            roomNo: room.roomNo,
            floorSection: Value(room.floorSection),
            totalBeds: Value(room.totalBeds),
          ),
        );
      }

      var seq = 0;
      for (final row in Sep2026Ledger.students) {
        seq++;
        final studentId = IdGenerator.student(seq);
        final rent = row.rent ?? AppConstants.defaultRent;
        final food = row.food ?? AppConstants.defaultFoodFee;
        var others = row.others ?? 0;
        final listedTotal = row.total;
        if (listedTotal != null &&
            row.others == null &&
            listedTotal > rent + food) {
          others = listedTotal - rent - food;
        }
        final discount = listedTotal == null
            ? 0.0
            : (rent + food + others - listedTotal).clamp(0, 1e9).toDouble();

        await _db.studentsDao.createStudent(
          StudentsCompanion.insert(
            studentId: studentId,
            name: row.name,
            fatherName: Value(row.fatherName),
            cnic: Value(row.cnic),
            contact: Value(_normalizePhone(row.phone)),
            address: Value(row.address),
            roomNo: Value(row.roomNo),
            bedNo: Value(row.bedNo),
            joiningDate: Value(joining),
            status: const Value(StudentStatus.active),
            monthlyRent: Value(rent),
            foodFee: Value(food),
          ),
        );

        if (listedTotal == null) continue;

        final total = BillingCalculator.totalBill(
          rent: rent,
          food: food,
          others: others,
          previousBalance: 0,
          discount: discount,
        );
        final received = row.received ?? 0;
        final remaining = BillingCalculator.remaining(total, received);
        final status = BillingCalculator.status(total, received);

        await _db.billingDao.createBill(
          MonthlyBillsCompanion.insert(
            billingId: IdGenerator.bill(month, seq),
            month: month,
            studentId: studentId,
            studentNameSnapshot: row.name,
            roomNoSnapshot: Value(row.roomNo),
            rent: Value(rent),
            food: Value(food),
            others: Value(others),
            discount: Value(discount),
            totalBill: Value(total),
            received: Value(received),
            remaining: Value(remaining),
            slipNo: Value(IdGenerator.slip(month, seq)),
            paymentStatus: Value(status),
          ),
        );

        if (received > 0) {
          paymentSeq++;
          await _db.paymentsDao.createPayment(
            PaymentsCompanion.insert(
              paymentId: IdGenerator.payment(paymentSeq),
              studentId: studentId,
              studentNameSnapshot: row.name,
              month: month,
              amountPaid: received,
              receiptNo: IdGenerator.receipt(
                AppConstants.defaultReceiptPrefix,
                month,
                paymentSeq,
              ),
              paymentMethod: const Value(PaymentMethod.cash),
              remarks: const Value('Imported from September 2026 ledger'),
            ),
          );
        }
      }
    });
  }

  static String? _normalizePhone(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    var digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return null;
    if (!digits.startsWith('0')) digits = '0$digits';
    return digits;
  }
}
