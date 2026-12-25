import 'package:flutter/material.dart';

import '../core/tokens.dart';

/// Ukurasa unaosogea wenye upana wa juu uliodhibitiwa.
class PageBody extends StatelessWidget {
  const PageBody({
    super.key,
    required this.children,
    this.header,
    this.maxWidth = 1040,
  });

  /// Sehemu ya juu inayosogea pamoja na ukurasa, upana wote.
  final Widget? header;
  final List<Widget> children;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final side = box.maxWidth > maxWidth + Tw.s8
            ? (box.maxWidth - maxWidth) / 2
            : Tw.s4;
        final list = EdgeInsets.fromLTRB(side, Tw.s6, side, Tw.s8);
        if (header == null) {
          return ListView(padding: list, children: children);
        }
        return ListView(
          padding: EdgeInsets.zero,
          children: [
            header!,
            Padding(
              padding: list,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Kadi nyeupe yenye kivuli laini; mpaka huonekana ukipitisha mouse.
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
          boxShadow: Tw.shadow,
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

/// Mduara wa maendeleo wenye asilimia katikati.
class ProgressRing extends StatelessWidget {
  const ProgressRing(
    this.value, {
    super.key,
    required this.color,
    this.size = 52,
  });
  final double value;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Asilimia ${(value * 100).round()}',
    excludeSemantics: true,
    child: SizedBox.square(
      dimension: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value),
        duration: motion(context, 800),
        curve: Curves.easeOutCubic,
        builder: (_, v, _) => Stack(
          fit: StackFit.expand,
          children: [
            CircularProgressIndicator(
              value: v,
              strokeWidth: size / 11,
              strokeCap: StrokeCap.round,
              color: color,
              backgroundColor: color.withValues(alpha: 0.15),
            ),
            Center(
              child: Text(
                '${(v * 100).round()}%',
                style: TextStyle(
                  fontSize: size / 4.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Icon ndani ya kisanduku chenye rangi hafifu.
class IconBadge extends StatelessWidget {
  const IconBadge(this.icon, this.color, {super.key});
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(Tw.s3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(Tw.rounded),
    ),
    child: Icon(icon, color: color, size: 24),
  );
}

/// Rangi ya kila somo/quiz kwa mpangilio.
Color accentAt(int i) =>
    const [Tw.blue600, Tw.coral, Tw.green, Tw.purple][i % 4];

void openPage(BuildContext context, Widget page) =>
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));

String? requiredField(String? v) =>
    (v?.trim().isEmpty ?? true) ? 'Sehemu hii inahitajika' : null;

class YearField extends StatelessWidget {
  const YearField({super.key, required this.value, required this.onChanged});
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Tw.s3),
    child: DropdownButtonFormField<int>(
      initialValue: value,
      decoration: const InputDecoration(labelText: 'Mwaka wa masomo'),
      items: [
        for (var y = 1; y <= 5; y++)
          DropdownMenuItem(value: y, child: Text('Mwaka $y')),
      ],
      onChanged: (y) => onChanged(y!),
    ),
  );
}
