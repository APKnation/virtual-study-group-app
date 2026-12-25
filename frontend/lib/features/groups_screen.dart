import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/models.dart';
import '../widgets/common.dart';
import 'group_detail_screen.dart';
import 'verification_screen.dart';

class GroupsScreen extends StatefulWidget {
  const GroupsScreen({super.key});

  @override
  State<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends State<GroupsScreen> {
  String _query = '';
  InstitutionType? _type;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final q = _query.toLowerCase();
    final results = state.groups
        .where(
          (g) =>
              (_type == null || g.type == _type) &&
              '${g.name} ${g.course} ${g.institution}'.toLowerCase().contains(
                q,
              ),
        )
        .toList();

    return PageBody(
      children: [
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Tafuta kwa jina, kozi au taasisi',
          ),
        ),
        const SizedBox(height: Tw.s3),
        Wrap(
          spacing: Tw.s2,
          runSpacing: Tw.s2,
          children: [
            ChoiceChip(
              label: const Text('Zote'),
              selected: _type == null,
              onSelected: (_) => setState(() => _type = null),
            ),
            for (final t in InstitutionType.values)
              ChoiceChip(
                label: Text(t.label),
                selected: _type == t,
                onSelected: (_) => setState(() => _type = t),
              ),
          ],
        ),
        SectionTitle(
          'Vikundi (${results.length})',
          action: FilledButton.icon(
            onPressed: () => !ensureVerified(context)
                ? null
                : showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    showDragHandle: true,
                    constraints: const BoxConstraints(maxWidth: 560),
                    builder: (_) => const _CreateGroupForm(),
                  ),
            icon: const Icon(Icons.add),
            label: const Text('Unda'),
          ),
        ),
        if (results.isEmpty) const EmptyState('Hakuna kikundi kinacholingana.'),
        for (final g in results)
          Panel(
            onTap: () => openGroup(context, g),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  g.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Muted('${g.course} · ${g.institution} (${g.type.label})'),
                const SizedBox(height: Tw.s2),
                Text(g.goal),
                const SizedBox(height: Tw.s3),
                Row(
                  children: [
                    Expanded(child: Muted('Wanachama ${g.members}')),
                    g.joined
                        ? OutlinedButton(
                            onPressed: () => state.toggleJoin(g),
                            child: const Text('Ondoka'),
                          )
                        : FilledButton(
                            onPressed: () {
                              if (ensureVerified(context)) state.toggleJoin(g);
                            },
                            child: const Text('Jiunge'),
                          ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CreateGroupForm extends StatefulWidget {
  const _CreateGroupForm();

  @override
  State<_CreateGroupForm> createState() => _CreateGroupFormState();
}

class _CreateGroupFormState extends State<_CreateGroupForm> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _course = TextEditingController();
  final _goal = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _course.dispose();
    _goal.dispose();
    super.dispose();
  }

  Widget _field(TextEditingController c, String label, int max) => Padding(
    padding: const EdgeInsets.only(bottom: Tw.s2),
    child: TextFormField(
      controller: c,
      maxLength: max,
      decoration: InputDecoration(labelText: label),
      validator: (v) =>
          (v?.trim().isEmpty ?? true) ? 'Sehemu hii inahitajika' : null,
    ),
  );

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      Tw.s6,
      0,
      Tw.s6,
      MediaQuery.viewInsetsOf(context).bottom + Tw.s6,
    ),
    child: SingleChildScrollView(
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionTitle('Unda kikundi kipya'),
            _field(_name, 'Jina la kikundi', 40),
            _field(_course, 'Kozi / somo', 60),
            _field(_goal, 'Lengo la kitaaluma', 140),
            FilledButton(
              onPressed: () {
                if (!_form.currentState!.validate()) return;
                AppScope.of(context).createGroup(
                  _name.text.trim(),
                  _course.text.trim(),
                  _goal.text.trim(),
                );
                Navigator.pop(context);
              },
              child: const Text('Unda kikundi'),
            ),
          ],
        ),
      ),
    ),
  );
}
