import 'package:fl_chart/fl_chart.dart';
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../domain/dashboard_stats.dart';

/// Palette cycled through for category segments.
const List<Color> _palette = [
  AppColors.brand,
  AppColors.info,
  AppColors.warning,
  AppColors.danger,
  AppColors.success,
  Color(0xFF7C3AED),
  Color(0xFF0EA5E9),
  AppColors.neutral,
];

/// Grouped bar chart of received income vs expenses across the trend window.
class IncomeTrendChart extends StatelessWidget {
  const IncomeTrendChart({super.key, required this.points});
  final List<MonthlyTrendPoint> points;

  @override
  Widget build(BuildContext context) {
    final hasData =
        points.any((p) => p.received > 0 || p.expenses > 0);
    if (!hasData) {
      return const SizedBox(
        height: 200,
        child: AppEmptyState(
          title: 'No trend data yet',
          message: 'Record payments and expenses to see the trend.',
        ),
      );
    }

    final maxVal = points
        .expand((p) => [p.received, p.expenses])
        .fold<double>(0, (a, b) => a > b ? a : b);
    final maxY = maxVal <= 0 ? 1.0 : maxVal * 1.25;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _Legend(color: AppColors.success, label: 'Received'),
            const SizedBox(width: AppSpacing.md),
            _Legend(color: AppColors.warning, label: 'Expenses'),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 220,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: maxY,
              barTouchData: BarTouchData(enabled: false),
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 24,
                    getTitlesWidget: (value, meta) {
                      final i = value.toInt();
                      if (i < 0 || i >= points.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          DateFormat('MMM').format(points[i].month),
                          style: fluent.FluentTheme.of(context)
                              .typography
                              .caption,
                        ),
                      );
                    },
                  ),
                ),
              ),
              barGroups: [
                for (var i = 0; i < points.length; i++)
                  BarChartGroupData(
                    x: i,
                    barsSpace: 3,
                    barRods: [
                      BarChartRodData(
                        toY: points[i].received,
                        color: AppColors.success,
                        width: 9,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(3)),
                      ),
                      BarChartRodData(
                        toY: points[i].expenses,
                        color: AppColors.warning,
                        width: 9,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(3)),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Pie chart breaking down expenses by category with a legend.
class ExpenseCategoryPie extends StatelessWidget {
  const ExpenseCategoryPie({
    super.key,
    required this.byCategory,
    required this.money,
  });

  final Map<String, double> byCategory;
  final String Function(num) money;

  @override
  Widget build(BuildContext context) {
    final entries = byCategory.entries.where((e) => e.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    if (entries.isEmpty) {
      return const SizedBox(
        height: 180,
        child: AppEmptyState(
          title: 'No expenses recorded',
          message: 'Add expenses to see the breakdown here.',
        ),
      );
    }
    final total = entries.fold<double>(0, (a, e) => a + e.value);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 150,
          height: 150,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 34,
              sections: [
                for (var i = 0; i < entries.length; i++)
                  PieChartSectionData(
                    value: entries[i].value,
                    color: _palette[i % _palette.length],
                    radius: 26,
                    showTitle: false,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < entries.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      _Dot(color: _palette[i % _palette.length]),
                      const SizedBox(width: 8),
                      Expanded(child: Text(entries[i].key)),
                      Text(
                        '${money(entries[i].value)}  '
                        '(${(entries[i].value / total * 100).toStringAsFixed(0)}%)',
                        style:
                            fluent.FluentTheme.of(context).typography.caption,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Donut chart showing occupied vs available beds.
class OccupancyDonut extends StatelessWidget {
  const OccupancyDonut({
    super.key,
    required this.occupied,
    required this.available,
  });

  final int occupied;
  final int available;

  @override
  Widget build(BuildContext context) {
    final total = occupied + available;
    final pct = total == 0 ? 0.0 : occupied / total;
    return Row(
      children: [
        SizedBox(
          width: 130,
          height: 130,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  sectionsSpace: 0,
                  centerSpaceRadius: 40,
                  sections: [
                    PieChartSectionData(
                      value: occupied.toDouble(),
                      color: AppColors.brand,
                      radius: 16,
                      showTitle: false,
                    ),
                    PieChartSectionData(
                      value: available.toDouble() <= 0 && occupied == 0
                          ? 1
                          : available.toDouble(),
                      color: AppColors.neutral.withValues(alpha: 0.2),
                      radius: 16,
                      showTitle: false,
                    ),
                  ],
                ),
              ),
              Text(
                '${(pct * 100).toStringAsFixed(0)}%',
                style: fluent.FluentTheme.of(context).typography.subtitle,
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                _Dot(color: AppColors.brand),
                const SizedBox(width: 8),
                Text('Occupied: $occupied'),
              ]),
              const SizedBox(height: 6),
              Row(children: [
                _Dot(color: AppColors.neutral.withValues(alpha: 0.4)),
                const SizedBox(width: 8),
                Text('Available: $available'),
              ]),
            ],
          ),
        ),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Dot(color: color),
        const SizedBox(width: 6),
        Text(label,
            style: fluent.FluentTheme.of(context).typography.caption),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
