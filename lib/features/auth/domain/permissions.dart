import '../../../app/navigation.dart';
import '../../../core/constants/enums.dart';

/// Maps each [UserRole] to the modules it may open and whether it may make
/// changes. Navigation is filtered by [destinationsFor]; write-restricted roles
/// (Viewer) hide create/edit/delete affordances via [canWrite].
class Permissions {
  const Permissions(this.role);

  final UserRole role;

  bool get canWrite => role != UserRole.viewer;

  bool can(AppDestination destination) =>
      destinationsFor(role).contains(destination);

  static const Set<AppDestination> _modules = {
    AppDestination.home,
    AppDestination.rooms,
    AppDestination.students,
    AppDestination.fee,
    AppDestination.revenue,
    AppDestination.reports,
    AppDestination.config,
  };

  static Set<AppDestination> destinationsFor(UserRole role) {
    switch (role) {
      case UserRole.superAdmin:
      case UserRole.manager:
      case UserRole.accountant:
      case UserRole.viewer:
        return _modules;
    }
  }
}
