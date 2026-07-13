import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/database_providers.dart';
import '../../../core/providers/ui_providers.dart';
import '../domain/dashboard_stats.dart';

/// Recomputes the dashboard KPIs for the selected month. It also depends on the
/// core data streams so the numbers refresh automatically whenever students,
/// bills, payments or expenses change anywhere in the app.
final dashboardStatsProvider = FutureProvider<DashboardStats>((ref) async {
  final month = ref.watch(selectedMonthProvider);

  // Establish dependencies on live data so the dashboard stays reactive.
  ref.watch(studentsStreamProvider);
  ref.watch(billingStreamProvider);
  ref.watch(paymentsStreamProvider);
  ref.watch(expensesStreamProvider);
  ref.watch(settingsStreamProvider);

  return ref.watch(dashboardRepositoryProvider).load(month);
});
