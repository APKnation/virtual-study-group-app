import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../widgets/common.dart';
import 'group_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.user!;
    final sessions = state.mySessions;

    return PageBody(
      children: [
        Text(
          'Habari, ${user.name}',
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        Muted('${user.programme} · ${user.institution}'),
        const SizedBox(height: Tw.s4),
        Wrap(
          spacing: Tw.s2,
          runSpacing: Tw.s2,
          children: [
            FilledButton.icon(
              onPressed: () => onNavigate(1),
              icon: const Icon(Icons.search),
              label: const Text('Tafuta kikundi'),
            ),
            OutlinedButton.icon(
              onPressed: () => onNavigate(3),
              icon: const Icon(Icons.quiz_outlined),
              label: const Text('Fanya jaribio'),
            ),
            OutlinedButton.icon(
              onPressed: () => onNavigate(4),
              icon: const Icon(Icons.auto_awesome_outlined),
              label: const Text('Uliza msaidizi'),
            ),
          ],
        ),
        const SectionTitle('Vipindi vinavyokuja'),
        if (sessions.isEmpty) const EmptyState('Hakuna kipindi kilichopangwa.'),
        for (final s in sessions.take(3))
          Panel(
            child: Row(
              children: [
                const Icon(Icons.event_outlined, color: Tw.amber600),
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
        SectionTitle(
          'Vikundi vyangu',
          action: TextButton(
            onPressed: () => onNavigate(1),
            child: const Text('Vyote'),
          ),
        ),
        if (state.myGroups.isEmpty)
          const EmptyState('Bado hujajiunga na kikundi.'),
        for (final g in state.myGroups)
          Panel(
            onTap: () => openGroup(context, g),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        g.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Muted('${g.course} · Wanachama ${g.members}'),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Tw.slate400),
              ],
            ),
          ),
      ],
    );
  }
}
