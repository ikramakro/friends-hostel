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
  static const double defaultRent = 11000;
  static const double defaultFoodFee = 6000;
  static const String defaultReceiptPrefix = 'FR3';
  static const String defaultCurrencySymbol = 'PKR';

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
