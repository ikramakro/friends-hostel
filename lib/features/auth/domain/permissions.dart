import '../../../app/navigation.dart';
import '../../../core/constants/enums.dart';

/// Maps each [UserRole] to the modules it may open and whether it may make
/// changes. Navigation is filtered by [destinationsFor]; write-restricted roles
/// (Viewer) hide create/edit/delete affordances via [canWrite].
///
/// Mirrors the product spec:
///  * Super Admin — everything.
///  * Manager — students, rooms, complaints, inventory, visitors, leave.
///  * Accountant — billing, payments, expenses, receipts, reports.
///  * Viewer — read-only access to data and reports.
class Permissions {
  const Permissions(this.role);

  final UserRole role;

  bool get canWrite => role != UserRole.viewer;

  bool can(AppDestination destination) =>
      destinationsFor(role).contains(destination);

  static const Set<AppDestination> _common = {
    AppDestination.dashboard,
    AppDestination.help,
  };

  static Set<AppDestination> destinationsFor(UserRole role) {
    switch (role) {
      case UserRole.superAdmin:
        return AppDestination.values.toSet();
      case UserRole.manager:
        return {
          ..._common,
          AppDestination.students,
          AppDestination.rooms,
          AppDestination.complaints,
          AppDestination.inventory,
          AppDestination.visitors,
          AppDestination.leave,
          AppDestination.receipts,
          AppDestination.reports,
        };
      case UserRole.accountant:
        return {
          ..._common,
          AppDestination.students,
          AppDestination.billing,
          AppDestination.payments,
          AppDestination.expenses,
          AppDestination.receipts,
          AppDestination.reports,
        };
      case UserRole.viewer:
        return {
          ..._common,
          AppDestination.students,
          AppDestination.rooms,
          AppDestination.receipts,
          AppDestination.reports,
        };
    }
  }
}
