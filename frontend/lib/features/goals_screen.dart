import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../widgets/common.dart';

/// Malengo na masomo binafsi ya mwanafunzi.
class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _subject = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _subject.dispose();
    super.dispose();
  }

  void _add() {
    if (!_form.currentState!.validate()) return;
    AppScope.of(context).addGoal(_title.text.trim(), _subject.text.trim());
    _title.clear();
    _subject.clear();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final done = state.goals.where((g) => g.done).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Malengo yangu')),
      body: PageBody(
        maxWidth: 720,
        children: [
          Panel(
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _title,
                    validator: requiredField,
                    decoration: const InputDecoration(labelText: 'Lengo lako'),
                  ),
                  const SizedBox(height: Tw.s3),
                  TextFormField(
                    controller: _subject,
                    validator: requiredField,
                    decoration: const InputDecoration(labelText: 'Somo'),
                  ),
                  const SizedBox(height: Tw.s3),
                  FilledButton(
                    onPressed: _add,
                    child: const Text('Ongeza lengo'),
                  ),
                ],
              ),
            ),
          ),
          if (state.goals.isEmpty)
            const EmptyState('Bado hujaweka lengo.')
          else ...[
            SectionTitle('Yametimia $done kati ya ${state.goals.length}'),
            ProgressLine(
              done / state.goals.length,
              label: 'Malengo yaliyotimia',
            ),
            const SizedBox(height: Tw.s4),
          ],
          for (final g in state.goals)
            Panel(
              child: Row(
                children: [
                  Checkbox(
                    value: g.done,
                    semanticLabel: g.title,
                    onChanged: (v) => state.setGoalDone(g, v ?? false),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          g.title,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            decoration: g.done
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        Muted(g.subject),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Futa lengo',
                    onPressed: () => state.removeGoal(g),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
