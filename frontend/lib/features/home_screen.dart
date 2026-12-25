import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/mock_data.dart';
import '../widgets/common.dart';
import 'goals_screen.dart';
import 'group_detail_screen.dart';
import 'notifications_screen.dart';
import 'schedule_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigate});
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final sessions = state.mySessions;
    final activities = [
      (
        title: 'Vikundi',
        detail: 'Umejiunga ${state.myGroups.length}',
        icon: Icons.groups_outlined,
        page: 1,
      ),
      (
        title: 'Maktaba',
        detail: 'Faili ${state.library.length}',
        icon: Icons.menu_book_outlined,
        page: 2,
      ),
      (
        title: 'Majaribio',
        detail: 'Yapo ${quizzes.length}',
        icon: Icons.quiz_outlined,
        page: 3,
      ),
      (
        title: 'Msaidizi',
        detail: 'Toleo la onyesho',
        icon: Icons.auto_awesome_outlined,
        page: 4,
      ),
    ];

    return PageBody(
      header: _Header(onNavigate: onNavigate),
      children: [
        const SectionTitle('Shughuli zako'),
        LayoutBuilder(
          builder: (context, box) {
            final columns = box.maxWidth >= 640 ? 4 : 2;
            final width = (box.maxWidth - Tw.s3 * (columns - 1)) / columns;
            return Wrap(
              spacing: Tw.s3,
              children: [
                for (final (i, a) in activities.indexed)
                  SizedBox(
                    width: width,
                    child: Panel(
                      onTap: () => onNavigate(a.page),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconBadge(a.icon, accentAt(i)),
                          const SizedBox(height: Tw.s3),
                          Text(
                            a.title,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Muted(a.detail),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        SectionTitle(
          'Vipindi vinavyokuja',
          action: TextButton(
            onPressed: () => openPage(context, const ScheduleScreen()),
            child: const Text('Ratiba'),
          ),
        ),
        if (sessions.isEmpty) const EmptyState('Hakuna kipindi kilichopangwa.'),
        for (final s in sessions.take(3))
          Panel(
            child: Row(
              children: [
                const IconBadge(Icons.event_outlined, Tw.coral),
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
        Panel(
          onTap: () => openPage(context, const GoalsScreen()),
          child: Row(
            children: [
              const IconBadge(Icons.flag_outlined, Tw.green),
              const SizedBox(width: Tw.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Malengo yangu',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Muted(
                      '${state.goals.where((g) => g.done).length} kati ya ${state.goals.length} yametimia',
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Tw.slate400),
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
        for (final (i, g) in state.myGroups.indexed)
          Panel(
            onTap: () => openGroup(context, g),
            child: Row(
              children: [
                IconBadge(Icons.school_outlined, accentAt(i)),
                const SizedBox(width: Tw.s3),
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

/// Header ya bluu yenye salamu na muhtasari wa majaribio.
class _Header extends StatelessWidget {
  const _Header({required this.onNavigate});
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.user!;
    final done = state.scores.length;
    final wide = MediaQuery.sizeOf(context).width >= Tw.md;

    return Container(
      margin: EdgeInsets.all(wide ? Tw.s4 : 0),
      decoration: BoxDecoration(
        color: Tw.blue700,
        borderRadius: wide
            ? BorderRadius.circular(Tw.roundedXl)
            : const BorderRadius.vertical(
                bottom: Radius.circular(Tw.roundedXl),
              ),
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1040),
            child: Padding(
              padding: const EdgeInsets.all(Tw.s6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Habari, ${user.name}',
                              style: const TextStyle(
                                color: Tw.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: Tw.s1),
                            Text(
                              '${user.programme} · ${user.institution}',
                              style: const TextStyle(color: Tw.white),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: Tw.s3),
                      IconButton(
                        tooltip: 'Arifa',
                        color: Tw.white,
                        onPressed: () =>
                            openPage(context, const NotificationsScreen()),
                        icon: Badge(
                          isLabelVisible: state.unread > 0,
                          label: Text('${state.unread}'),
                          child: const Icon(Icons.notifications_outlined),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Wasifu',
                        onPressed: () => onNavigate(6),
                        icon: CircleAvatar(
                          backgroundColor: Tw.white,
                          foregroundColor: Tw.blue700,
                          child: Text(
                            user.name.isEmpty
                                ? '?'
                                : user.name.characters.first.toUpperCase(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Tw.s6),
                  Panel(
                    onTap: () => onNavigate(3),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Majaribio uliyofanya',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: Tw.s3),
                              ProgressLine(
                                done / quizzes.length,
                                label: 'Majaribio uliyofanya',
                              ),
                              const SizedBox(height: Tw.s2),
                              Muted('$done kati ya ${quizzes.length}'),
                            ],
                          ),
                        ),
                        const SizedBox(width: Tw.s4),
                        const CircleAvatar(
                          backgroundColor: Tw.blue700,
                          foregroundColor: Tw.white,
                          child: Icon(Icons.arrow_forward),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
