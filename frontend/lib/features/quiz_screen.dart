import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../widgets/common.dart';

class QuizListScreen extends StatelessWidget {
  const QuizListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scores = AppScope.of(context).scores;
    return PageBody(
      children: [
        for (final quiz in quizzes)
          Panel(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => _QuizPlayer(quiz)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        quiz.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Muted(
                        '${quiz.course} · Maswali ${quiz.questions.length}'
                        '${scores.containsKey(quiz.title) ? ' · Alama bora ${(scores[quiz.title]! * 100).round()}%' : ''}',
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.play_arrow, color: Tw.blue700),
              ],
            ),
          ),
      ],
    );
  }
}

class _QuizPlayer extends StatefulWidget {
  const _QuizPlayer(this.quiz);
  final Quiz quiz;

  @override
  State<_QuizPlayer> createState() => _QuizPlayerState();
}

class _QuizPlayerState extends State<_QuizPlayer> {
  int _index = 0;
  int _correct = 0;
  int? _picked;
  bool _done = false;

  void _pick(int i) {
    if (_picked != null) return;
    setState(() {
      _picked = i;
      if (i == widget.quiz.questions[_index].answer) _correct++;
    });
  }

  void _next() {
    final total = widget.quiz.questions.length;
    if (_index == total - 1) {
      AppScope.of(context).saveScore(widget.quiz.title, _correct / total);
      setState(() => _done = true);
    } else {
      setState(() {
        _index++;
        _picked = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.quiz.questions.length;
    final question = widget.quiz.questions[_index];
    final answered = _picked != null;

    return Scaffold(
      appBar: AppBar(title: Text(widget.quiz.title)),
      body: PageBody(
        maxWidth: 640,
        children: _done
            ? [
                Text(
                  'Umepata $_correct kati ya $total',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: Tw.s4),
                ProgressLine(_correct / total, label: 'Alama'),
                const SizedBox(height: Tw.s6),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Rudi kwenye majaribio'),
                ),
              ]
            : [
                Muted('Swali ${_index + 1} kati ya $total'),
                const SizedBox(height: Tw.s2),
                ProgressLine((_index + 1) / total, label: 'Hatua'),
                const SizedBox(height: Tw.s6),
                Text(
                  question.text,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: Tw.s4),
                for (var i = 0; i < question.options.length; i++)
                  _Option(
                    text: question.options[i],
                    correct: answered && i == question.answer,
                    wrong: answered && i == _picked && i != question.answer,
                    onTap: () => _pick(i),
                  ),
                if (answered) ...[
                  Text(question.explanation),
                  const SizedBox(height: Tw.s4),
                  FilledButton(
                    onPressed: _next,
                    child: Text(
                      _index == total - 1 ? 'Maliza' : 'Swali linalofuata',
                    ),
                  ),
                ],
              ],
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.text,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });
  final String text;
  final bool correct;
  final bool wrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = correct ? Tw.green700 : (wrong ? Tw.red700 : null);
    return Panel(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: color,
                fontWeight: color == null ? null : FontWeight.w700,
              ),
            ),
          ),
          // Alama ya icon ili isitegemee rangi pekee.
          if (correct)
            const Icon(
              Icons.check_circle,
              color: Tw.green700,
              semanticLabel: 'Sahihi',
            ),
          if (wrong)
            const Icon(
              Icons.cancel,
              color: Tw.red700,
              semanticLabel: 'Si sahihi',
            ),
        ],
      ),
    );
  }
}
