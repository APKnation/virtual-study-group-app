import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/models.dart';
import '../widgets/common.dart';
import 'share_resource_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String _query = '';
  ResourceKind? _kind;

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final results = AppScope.of(context).library
        .where(
          (r) =>
              (_kind == null || r.kind == _kind) &&
              '${r.title} ${r.course}'.toLowerCase().contains(q),
        )
        .toList();

    return PageBody(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(
            onPressed: () => openPage(context, const ShareResourceScreen()),
            icon: const Icon(Icons.upload_file_outlined),
            label: const Text('Shiriki notes'),
          ),
        ),
        const SizedBox(height: Tw.s3),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Tafuta notes, vitabu, past papers',
          ),
        ),
        const SizedBox(height: Tw.s3),
        Wrap(
          spacing: Tw.s2,
          runSpacing: Tw.s2,
          children: [
            ChoiceChip(
              label: const Text('Zote'),
              selected: _kind == null,
              onSelected: (_) => setState(() => _kind = null),
            ),
            for (final k in ResourceKind.values)
              ChoiceChip(
                label: Text(k.label),
                selected: _kind == k,
                onSelected: (_) => setState(() => _kind = k),
              ),
          ],
        ),
        const SizedBox(height: Tw.s4),
        if (results.isEmpty) const EmptyState('Hakuna matokeo.'),
        for (final r in results) ResourceTile(r),
      ],
    );
  }
}

class ResourceTile extends StatelessWidget {
  const ResourceTile(this.resource, {super.key});
  final Resource resource;

  @override
  Widget build(BuildContext context) => Panel(
    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Kufungua faili kutawezeshwa backend ikiunganishwa.'),
      ),
    ),
    child: Row(
      children: [
        Icon(
          resource.kind == ResourceKind.book
              ? Icons.menu_book_outlined
              : Icons.description_outlined,
          color: Tw.blue700,
        ),
        const SizedBox(width: Tw.s3),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                resource.title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Muted(
                '${resource.kind.label} · ${resource.course}${resource.pages > 0 ? ' · Kurasa ${resource.pages}' : ''} · ${resource.author}',
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
