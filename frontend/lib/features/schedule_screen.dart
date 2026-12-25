import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../widgets/common.dart';
import 'group_detail_screen.dart';

/// Vipindi vyote vijavyo vya vikundi vyako, vimepangwa kwa siku.
class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final sessions = state.mySessions
        .where((s) => s.when.isAfter(DateTime.now()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Ratiba')),
      body: PageBody(
        maxWidth: 720,
        children: [
          if (sessions.isEmpty)
            const EmptyState(
              'Hakuna kipindi. Panga kimoja ndani ya kikundi chako.',
            ),
          for (final (i, s) in sessions.indexed)
            Panel(
              onTap: () => openGroup(
                context,
                state.groups.firstWhere((g) => g.id == s.groupId),
              ),
              child: Row(
                children: [
                  IconBadge(Icons.event_outlined, accentAt(i)),
                  const SizedBox(width: Tw.s3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Muted('${formatWhen(s.when)} · ${s.mode}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
