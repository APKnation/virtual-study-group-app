import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../widgets/common.dart';

/// Kila alichotuma au kufanya mtumiaji, pamoja na muda.
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  String _stamp(DateTime d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.day)}/${two(d.month)}/${d.year}, ${two(d.hour)}:${two(d.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final activities = AppScope.of(context).activities;
    return Scaffold(
      appBar: AppBar(title: const Text('Historia yangu')),
      body: PageBody(
        maxWidth: 720,
        children: [
          if (activities.isEmpty)
            const EmptyState('Bado hujatuma wala kufanya kitu.'),
          for (final a in activities)
            Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a.action,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(a.detail, maxLines: 3, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: Tw.s1),
                  Muted(_stamp(a.at)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
