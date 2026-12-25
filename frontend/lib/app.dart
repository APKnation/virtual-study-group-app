import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'core/tokens.dart';
import 'data/app_state.dart';
import 'features/auth_screen.dart';
import 'features/app_shell.dart';

class StudyGroupApp extends StatefulWidget {
  const StudyGroupApp({super.key});

  @override
  State<StudyGroupApp> createState() => _StudyGroupAppState();
}

class _StudyGroupAppState extends State<StudyGroupApp> {
  final _state = AppState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // AppScope iko juu ya Navigator ili kurasa zote ziione.
    return AppScope(
      state: _state,
      child: MaterialApp(
        title: 'Soma Pamoja',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: Builder(
          builder: (context) => AnimatedSwitcher(
            duration: motion(context, 300),
            child: AppScope.of(context).user == null
                ? const AuthScreen()
                : const AppShell(),
          ),
        ),
      ),
    );
  }
}
