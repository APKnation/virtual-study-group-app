import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/models.dart';
import '../widgets/common.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _institution = TextEditingController();
  final _programme = TextEditingController();
  InstitutionType? _type;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_type != null) return; // Jaza mara moja tu.
    final user = AppScope.of(context).user!;
    _name.text = user.name;
    _institution.text = user.institution;
    _programme.text = user.programme;
    _type = user.type;
  }

  @override
  void dispose() {
    _name.dispose();
    _institution.dispose();
    _programme.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    AppScope.of(context).updateProfile(
      Student(
        name: _name.text.trim(),
        institution: _institution.text.trim(),
        type: _type!,
        programme: _programme.text.trim(),
      ),
    );
    Navigator.pop(context);
  }

  Widget _field(TextEditingController c, String label) => Padding(
    padding: const EdgeInsets.only(bottom: Tw.s3),
    child: TextFormField(
      controller: c,
      validator: requiredField,
      decoration: InputDecoration(labelText: label),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Hariri wasifu')),
    body: PageBody(
      maxWidth: 640,
      children: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _field(_name, 'Jina kamili'),
              Padding(
                padding: const EdgeInsets.only(bottom: Tw.s3),
                child: DropdownButtonFormField<InstitutionType>(
                  initialValue: _type,
                  decoration: const InputDecoration(
                    labelText: 'Aina ya taasisi',
                  ),
                  items: [
                    for (final t in InstitutionType.values)
                      DropdownMenuItem(value: t, child: Text(t.label)),
                  ],
                  onChanged: (t) => setState(() => _type = t),
                ),
              ),
              _field(_institution, 'Jina la taasisi'),
              _field(_programme, 'Programu ya masomo'),
              FilledButton(onPressed: _save, child: const Text('Hifadhi')),
            ],
          ),
        ),
      ],
    ),
  );
}
