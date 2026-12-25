import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../widgets/attachments.dart';
import '../widgets/chat.dart';
import '../widgets/common.dart';
import 'library_screen.dart';
import 'verification_screen.dart';

void openGroup(BuildContext context, StudyGroup group) => Navigator.push(
  context,
  MaterialPageRoute<void>(builder: (_) => GroupDetailScreen(group)),
);

class GroupDetailScreen extends StatelessWidget {
  const GroupDetailScreen(this.group, {super.key});
  final StudyGroup group;

  Future<void> _schedule(BuildContext context) async {
    final state = AppScope.of(context);
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 180)),
    );
    if (date == null || !context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 18, minute: 0),
    );
    if (time == null || !context.mounted) return;
    final when = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (when.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chagua muda ambao haujapita.')),
      );
      return;
    }
    state.addSession(group, 'Kipindi: ${group.course}', when);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final sessions = state.sessions
        .where((s) => s.groupId == group.id)
        .toList();
    final files = state.library.where((r) => r.course == group.course).toList();

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(group.name),
          bottom: group.joined
              ? const TabBar(
                  tabs: [
                    Tab(text: 'Majadiliano'),
                    Tab(text: 'Notes'),
                    Tab(text: 'Vipindi'),
                    Tab(text: 'Wanachama'),
                  ],
                )
              : null,
        ),
        body: !group.joined
            ? PageBody(
                children: [
                  Text(group.goal),
                  Muted('${group.course} · Wanachama ${group.members}'),
                  const SizedBox(height: Tw.s4),
                  FilledButton(
                    onPressed: () {
                      if (ensureVerified(context)) state.toggleJoin(group);
                    },
                    child: const Text('Jiunge ili uone majadiliano'),
                  ),
                ],
              )
            : TabBarView(
                children: [
                  ChatView(
                    messages: group.messages,
                    hint: 'Andika ujumbe',
                    empty: 'Anzisha mjadala wa kwanza.',
                    footer: state.verified
                        ? null
                        : const VerifyPrompt(
                            'Thibitisha uanafunzi ili uandike au utume faili.',
                          ),
                    onSend: (text) => state.sendMessage(group, text),
                    onAttach: () async {
                      final files = await pickAttachments(context);
                      if (files.isNotEmpty) state.sendFiles(group, files);
                    },
                  ),
                  PageBody(
                    children: [
                      if (files.isEmpty) const EmptyState('Hakuna notes bado.'),
                      for (final r in files) ResourceTile(r),
                    ],
                  ),
                  PageBody(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FilledButton.icon(
                          onPressed: () {
                            if (ensureVerified(context)) _schedule(context);
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Panga kipindi'),
                        ),
                      ),
                      const SizedBox(height: Tw.s3),
                      if (sessions.isEmpty)
                        const EmptyState('Hakuna kipindi kilichopangwa.'),
                      for (final s in sessions)
                        Panel(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Muted('${formatWhen(s.when)} · ${s.mode}'),
                            ],
                          ),
                        ),
                    ],
                  ),
                  PageBody(
                    children: [
                      for (final (i, name) in [
                        '${state.user!.name} (wewe)',
                        ...sampleMembers.take(group.members - 1),
                      ].indexed)
                        Panel(
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: accentAt(i)
                                    .withValues(alpha: 0.15),
                                foregroundColor: Tw.slate900,
                                child: Text(
                                  name.characters.first.toUpperCase(),
                                ),
                              ),
                              const SizedBox(width: Tw.s3),
                              Expanded(child: Text(name)),
                            ],
                          ),
                        ),
                      if (group.members > sampleMembers.length + 1)
                        Muted(
                          'Na wengine ${group.members - sampleMembers.length - 1} (data ya mfano)',
                        ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
