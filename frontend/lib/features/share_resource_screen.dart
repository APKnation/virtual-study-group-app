import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/models.dart';
import '../widgets/common.dart';

class ShareResourceScreen extends StatefulWidget {
  const ShareResourceScreen({super.key});

  @override
  State<ShareResourceScreen> createState() => _ShareResourceScreenState();
}

class _ShareResourceScreenState extends State<ShareResourceScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _course = TextEditingController();
  ResourceKind _kind = ResourceKind.notes;

  @override
  void dispose() {
    _title.dispose();
    _course.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    final state = AppScope.of(context);
    state.addResource(
      Resource(
        _title.text.trim(),
        _course.text.trim(),
        _kind,
        state.user!.name,
        0,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Shiriki notes')),
    body: PageBody(
      maxWidth: 640,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _title,
                validator: requiredField,
                decoration: const InputDecoration(labelText: 'Kichwa'),
              ),
              const SizedBox(height: Tw.s3),
              TextFormField(
                controller: _course,
                validator: requiredField,
                decoration: const InputDecoration(labelText: 'Kozi / somo'),
              ),
              const SizedBox(height: Tw.s3),
              Wrap(
                spacing: Tw.s2,
                children: [
                  for (final k in ResourceKind.values)
                    ChoiceChip(
                      label: Text(k.label),
                      selected: _kind == k,
                      onSelected: (_) => setState(() => _kind = k),
                    ),
                ],
              ),
              const SizedBox(height: Tw.s3),
              const Muted(
                'Kuchagua na kupakia faili kutaongezwa pamoja na backend.',
              ),
              const SizedBox(height: Tw.s4),
              FilledButton(
                onPressed: _save,
                child: const Text('Ongeza kwenye maktaba'),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
