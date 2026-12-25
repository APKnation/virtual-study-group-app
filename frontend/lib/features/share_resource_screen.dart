import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/models.dart';
import '../widgets/attachments.dart';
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
  final _files = <Attachment>[];
  ResourceKind _kind = ResourceKind.notes;

  @override
  void dispose() {
    _title.dispose();
    _course.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final picked = await pickAttachments(context);
    if (mounted) setState(() => _files.addAll(picked));
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    if (_files.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chagua angalau faili moja.')),
      );
      return;
    }
    final state = AppScope.of(context);
    state.addResource(
      Resource(
        _title.text.trim(),
        _course.text.trim(),
        _kind,
        state.user!.name,
        0,
        files: List.of(_files),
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
              OutlinedButton.icon(
                onPressed: _pick,
                icon: const Icon(Icons.attach_file),
                label: const Text('Ongeza picha au faili'),
              ),
              for (final f in _files)
                AttachmentTile(
                  f,
                  onRemove: () => setState(() => _files.remove(f)),
                ),
              const Muted(
                'Mwisho MB 20 kwa faili. Faili hazitumwi kwenye server bado.',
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
