import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';

import 'app_empty_state.dart';
import 'app_page.dart';

/// Honest placeholder for modules whose UI is being built out after the
/// foundation. It is not fake data — it clearly communicates status.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key, required this.title, this.note});

  final String title;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: title,
      subtitle: 'Module',
      child: AppEmptyState(
        icon: fluent.FluentIcons.build_queue,
        title: '$title module is under construction',
        message: note ??
            'The data layer for this module is ready. The screen UI is being '
                'built on top of the same live database.',
      ),
    );
  }
}
