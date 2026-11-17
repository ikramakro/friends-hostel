import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:friends3_hms/features/dashboard/presentation/widgets/kpi_card.dart';

void main() {
  testWidgets('KpiCard scales a full rupee amount instead of truncating it',
      (tester) async {
    await tester.pumpWidget(
      fluent.FluentApp(
        home: Center(
          child: SizedBox(
            width: 220,
            child: KpiCard(
              label: 'Expected revenue',
              value: 'PKR 3,222,100',
              icon: fluent.FluentIcons.money,
              onTap: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('PKR 3,222,100'), findsOneWidget);
    expect(find.textContaining('…'), findsNothing);
    final fitted = tester.getSize(find.byType(FittedBox));
    expect(fitted.width, lessThanOrEqualTo(160));
    final paragraph =
        tester.renderObject<RenderParagraph>(find.text('PKR 3,222,100'));
    expect(paragraph.didExceedMaxLines, isFalse);
  });
}
