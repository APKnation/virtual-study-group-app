import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/mock_data.dart';
import '../widgets/common.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scores = AppScope.of(context).scores;
    final total = weeklyHours.values.fold(0.0, (a, b) => a + b);
    final top = weeklyHours.values.reduce((a, b) => a > b ? a : b);

    return PageBody(
      children: [
        SectionTitle('Saa za kujisomea wiki hii: $total (mfano)'),
        Panel(
          child: SizedBox(
            height: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final e in weeklyHours.entries)
                  Expanded(
                    child: Semantics(
                      label: '${e.key}: saa ${e.value}',
                      excludeSemantics: true,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: 140 * e.value / top),
                            duration: motion(context, 600),
                            curve: Curves.easeOutCubic,
                            builder: (_, h, _) => Container(
                              height: h,
                              margin: const EdgeInsets.symmetric(
                                horizontal: Tw.s2,
                              ),
                              color: Tw.blue600,
                            ),
                          ),
                          const SizedBox(height: Tw.s2),
                          Muted(e.key),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SectionTitle('Alama za majaribio'),
        for (final (i, quiz) in quizzes.indexed)
          Panel(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        quiz.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Muted(
                        scores.containsKey(quiz.title)
                            ? 'Alama bora'
                            : 'Bado hujafanya',
                      ),
                    ],
                  ),
                ),
                ProgressRing(scores[quiz.title] ?? 0, color: accentAt(i)),
              ],
            ),
          ),
      ],
    );
  }
}
