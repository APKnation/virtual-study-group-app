import 'package:flutter/material.dart';

import '../core/tokens.dart';

/// Ukurasa unaosogea wenye upana wa juu uliodhibitiwa.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.children, this.maxWidth = 1040});
  final List<Widget> children;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final side = box.maxWidth > maxWidth + Tw.s8
            ? (box.maxWidth - maxWidth) / 2
            : Tw.s4;
        return ListView(
          padding: EdgeInsets.fromLTRB(side, Tw.s6, side, Tw.s8),
          children: children,
        );
      },
    );
  }
}

/// Sanduku lenye mpaka (bila kivuli); hubadilika ukipitisha mouse.
class Panel extends StatefulWidget {
  const Panel({super.key, required this.child, this.onTap});
  final Widget child;
  final VoidCallback? onTap;

  @override
  State<Panel> createState() => _PanelState();
}

class _PanelState extends State<Panel> {
  bool _active = false;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(Tw.roundedLg);
    return Padding(
      padding: const EdgeInsets.only(bottom: Tw.s3),
      child: AnimatedContainer(
        duration: motion(context, 150),
        decoration: BoxDecoration(
          color: Tw.white,
          borderRadius: radius,
          border: Border.all(color: _active ? Tw.blue600 : Tw.slate200),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: widget.onTap,
            onHover: (v) => setState(() => _active = v),
            child: Padding(
              padding: const EdgeInsets.all(Tw.s4),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.action});
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: Tw.s4, bottom: Tw.s3),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              text,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ),
        ?action,
      ],
    ),
  );
}

class Muted extends StatelessWidget {
  const Muted(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(color: Tw.slate500, fontSize: 13));
}

class EmptyState extends StatelessWidget {
  const EmptyState(this.message, {super.key});
  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(Tw.s8),
    child: Center(child: Muted(message)),
  );
}

/// Mstari wa maendeleo unaojaza taratibu.
class ProgressLine extends StatelessWidget {
  const ProgressLine(this.value, {super.key, this.label});
  final double value;
  final String? label;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: value),
    duration: motion(context, 700),
    curve: Curves.easeOutCubic,
    builder: (_, v, _) => LinearProgressIndicator(
      value: v,
      minHeight: 6,
      borderRadius: BorderRadius.circular(3),
      backgroundColor: Tw.slate100,
      semanticsLabel: label,
    ),
  );
}

String formatWhen(DateTime d) {
  const days = [
    'Jumatatu',
    'Jumanne',
    'Jumatano',
    'Alhamisi',
    'Ijumaa',
    'Jumamosi',
    'Jumapili',
  ];
  String two(int n) => n.toString().padLeft(2, '0');
  return '${days[d.weekday - 1]} ${d.day}/${d.month}, ${two(d.hour)}:${two(d.minute)}';
}
