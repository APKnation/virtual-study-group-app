import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../widgets/common.dart';
import 'activity_screen.dart';
import 'edit_profile_screen.dart';
import 'verification_screen.dart';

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
      'Mwaka': 'Mwaka ${user.year}',
      'Namba ya usajili': user.regNumber,
      'Hali': user.status.label,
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
        if (!user.verified)
          const VerifyPrompt('Thibitisha uanafunzi ili uweze kushiriki.'),
        Panel(
          onTap: () => openPage(context, const ActivityScreen()),
          child: Row(
            children: [
              const IconBadge(Icons.history, Tw.purple),
              const SizedBox(width: Tw.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Historia yangu',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Muted('Vitendo ${state.activities.length}'),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Tw.slate400),
            ],
          ),
        ),
        FilledButton.icon(
          onPressed: () => openPage(context, const EditProfileScreen()),
          icon: const Icon(Icons.edit_outlined),
          label: const Text('Hariri wasifu'),
        ),
        const SizedBox(height: Tw.s2),
        OutlinedButton.icon(
          onPressed: state.signOut,
          icon: const Icon(Icons.logout),
          label: const Text('Toka'),
        ),
      ],
    );
  }
}
