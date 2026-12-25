import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../widgets/common.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.user!;
    final rows = {
      'Jina': user.name,
      'Aina ya taasisi': user.type.label,
      'Taasisi': user.institution,
      'Programu': user.programme,
      'Vikundi': '${state.myGroups.length}',
    };

    return PageBody(
      maxWidth: 640,
      children: [
        Panel(
          child: Column(
            children: [
              for (final e in rows.entries)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Tw.s2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 130, child: Muted(e.key)),
                      Expanded(child: Text(e.value)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        OutlinedButton.icon(
          onPressed: state.signOut,
          icon: const Icon(Icons.logout),
          label: const Text('Toka'),
        ),
      ],
    );
  }
}
