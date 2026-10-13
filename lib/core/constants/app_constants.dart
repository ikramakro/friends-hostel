/// Static, compile-time constants for the application. Values that an admin can
/// change at runtime (rent, food fee, currency, receipt prefix, ...) live in the
/// `AppSettings` table instead — these are only defaults and fixed catalog lists.
library;

class AppConstants {
  AppConstants._();

  static const String appName = 'Friends 3 Hostel Management System';
  static const String shortName = 'Friends 3 Hostel';
  static const String systemVersion = '1.0.0';

  // Default settings used when seeding an empty database.
  static const String defaultHostelName = 'Friends 3 Hostel';
  static const double defaultRent = 12000;
  static const double defaultFoodFee = 5000;
  static const double defaultSecurityDeposit = 0;
  static const int defaultBedsPerRoom = 4;
  static const String defaultReceiptPrefix = 'FR3';
  static const String defaultCurrencySymbol = 'PKR';

  static const String defaultAdminUsername = 'admin';
  static const String defaultAdminPassword = 'admin123';

  static const String superAdminName = 'Akro';
  static const String superAdminUsername = 'akro@gmail.com';
  static const String superAdminEmail = 'akro@gmail.com';
  static const String superAdminPassword = 'akro1234';

  /// How long a successful local sign-in stays valid across app restarts.
  static const Duration sessionDuration = Duration(hours: 24);

  /// Default expense categories shown in the expense form.
  static const List<String> defaultExpenseCategories = [
    'Electricity',
    'Gas',
    'Internet',
    'Staff Salary',
    'Food/Kitchen',
    'Maintenance',
    'Cleaning',
    'Other',
  ];

  /// Default inventory categories.
  static const List<String> inventoryCategories = [
    'Furniture',
    'Electronics',
    'Kitchen',
    'Cleaning',
    'Bedding',
    'Other',
  ];
}

/// Student education type and university semester options used in forms and imports.
class EducationCatalog {
  EducationCatalog._();

  static const mdcat = 'MDCAT';
  static const fsc1st = 'FSC 1st';
  static const fsc2nd = 'FSC 2nd';
  static const university = 'University';

  static const List<String> types = [mdcat, fsc1st, fsc2nd, university];

  static const List<String> semesters = [
    '1st Sem',
    '2nd Sem',
    '3rd Sem',
    '4th Sem',
    '5th Sem',
    '6th Sem',
    '7th Sem',
    '8th Sem',
    '9th Sem',
    '10th Sem',
  ];

  static bool isUniversity(String? type) => type == university;

  static String? parseType(String? raw) {
    final n = (raw ?? '').trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    if (n.isEmpty) return null;
    if (n == 'mdcat') return mdcat;
    if (n == 'fsc1st' ||
        n == 'fsc1' ||
        n == 'fscfirst' ||
        n == 'fscpart1' ||
        n == '1styear' ||
        n == 'fscyear1') {
      return fsc1st;
    }
    if (n == 'fsc2nd' ||
        n == 'fsc2' ||
        n == 'fscsecond' ||
        n == 'fscpart2' ||
        n == '2ndyear' ||
        n == 'fscyear2') {
      return fsc2nd;
    }
    if (n == 'university' || n == 'uni' || n == 'universty') return university;
    for (final type in types) {
      if (type.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '') == n) {
        return type;
      }
    }
    return null;
  }

  static String? parseSemester(String? raw) {
    final t = (raw ?? '').trim();
    if (t.isEmpty) return null;
    final n = int.tryParse(RegExp(r'\d+').firstMatch(t)?.group(0) ?? '');
    if (n == null || n < 1 || n > semesters.length) return null;
    return semesters[n - 1];
  }
}
