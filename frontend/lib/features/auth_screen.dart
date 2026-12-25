import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/models.dart';
import '../widgets/common.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _institution = TextEditingController();
  final _programme = TextEditingController();
  InstitutionType _type = InstitutionType.university;
  final _regNumber = TextEditingController();
  int _year = 1;
  bool _register = false;
  bool _hide = true;

  @override
  void dispose() {
    for (final c in [
      _name,
      _email,
      _password,
      _institution,
      _programme,
      _regNumber,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    // Onyesho tu: hakuna uthibitishaji halisi hadi backend iwepo.
    AppScope.of(context).signIn(
      Student(
        name: _register ? _name.text.trim() : _email.text.split('@').first,
        institution: _register ? _institution.text.trim() : 'UDOM',
        type: _register ? _type : InstitutionType.university,
        programme: _register ? _programme.text.trim() : 'BSc Computer Science',
        year: _register ? _year : 2,
        regNumber: _register ? _regNumber.text.trim() : 'DEMO-001',
      ),
    );
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Sehemu hii inahitajika' : null;

  Widget _field(
    TextEditingController c,
    String label, {
    String? Function(String?)? validator,
    TextInputType? keyboard,
    bool password = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Tw.s3),
      child: TextFormField(
        controller: c,
        keyboardType: keyboard,
        obscureText: password && _hide,
        validator: validator ?? _required,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: password
              ? IconButton(
                  tooltip: _hide ? 'Onyesha nenosiri' : 'Ficha nenosiri',
                  icon: Icon(
                    _hide
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () => setState(() => _hide = !_hide),
                )
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= Tw.lg;
    final form = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(Tw.s6),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Form(
            key: _form,
            child: AnimatedSize(
              duration: motion(context, 250),
              alignment: Alignment.topCenter,
              curve: Curves.easeOut,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _register ? 'Fungua akaunti' : 'Ingia kwenye akaunti',
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: Tw.s6),
                  if (_register) _field(_name, 'Jina kamili'),
                  _field(
                    _email,
                    'Barua pepe',
                    keyboard: TextInputType.emailAddress,
                    validator: (v) =>
                        RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                            .hasMatch(v?.trim() ?? '')
                        ? null
                        : 'Weka barua pepe sahihi',
                  ),
                  _field(
                    _password,
                    'Nenosiri',
                    password: true,
                    validator: (v) =>
                        (v?.length ?? 0) >= 8 ? null : 'Angalau herufi 8',
                  ),
                  if (_register) ...[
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
                        onChanged: (t) => setState(() => _type = t!),
                      ),
                    ),
                    _field(_institution, 'Jina la taasisi'),
                    _field(_programme, 'Programu ya masomo'),
                    YearField(value: _year, onChanged: (y) => _year = y),
                    _field(_regNumber, 'Namba ya usajili wa chuo'),
                  ],
                  const SizedBox(height: Tw.s2),
                  FilledButton(
                    onPressed: _submit,
                    child: Text(_register ? 'Jisajili' : 'Ingia'),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _register = !_register),
                    child: Text(
                      _register
                          ? 'Una akaunti tayari? Ingia'
                          : 'Huna akaunti? Jisajili',
                    ),
                  ),
                  const Text(
                    'Toleo la majaribio: taarifa hazihifadhiwi wala kutumwa popote.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Tw.slate500, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return Scaffold(
      backgroundColor: Tw.white,
      body: SafeArea(
        child: wide
            ? Row(
                children: [
                  const Expanded(child: _Intro()),
                  Expanded(child: form),
                ],
              )
            : form,
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();

  @override
  Widget build(BuildContext context) => Container(
    color: Tw.blue900,
    padding: const EdgeInsets.all(48),
    child: const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Soma Pamoja',
          style: TextStyle(
            color: Tw.blue100,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: Tw.s4),
        Text(
          'Jifunze na wenzako,\nhata mkiwa mbali.',
          style: TextStyle(
            color: Tw.white,
            fontSize: 36,
            height: 1.2,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: Tw.s4),
        Text(
          'Vikundi, notes, past papers na majaribio kwa wanafunzi wa vyuo na VETA Tanzania.',
          style: TextStyle(color: Tw.blue100, fontSize: 16, height: 1.5),
        ),
      ],
    ),
  );
}
