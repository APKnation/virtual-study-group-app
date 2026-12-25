import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../core/tokens.dart';
import '../data/models.dart';
import 'common.dart';

/// Kikomo cha ukubwa wa faili moja. Backend nayo lazima ikikague.
const maxFileBytes = 20 * 1024 * 1024;

const _images = ['jpg', 'jpeg', 'png', 'gif', 'webp'];

enum _Source {
  image('Picha', Icons.image_outlined, _images),
  camera('Piga picha', Icons.photo_camera_outlined, _images),
  pdf('PDF', Icons.picture_as_pdf_outlined, ['pdf']),
  office('Word, PowerPoint, Excel', Icons.description_outlined, [
    'doc', 'docx', 'ppt', 'pptx', 'xls', 'xlsx', 'odt', 'odp', 'ods', //
  ]),
  other('Maandishi na vitabu', Icons.folder_open_outlined, [
    'txt', 'md', 'rtf', 'csv', 'epub', 'zip', //
  ]);

  const _Source(this.label, this.icon, this.extensions);
  final String label;
  final IconData icon;
  final List<String> extensions;
}

/// Huonyesha chaguo za kupakia, kisha hurudisha faili zilizochaguliwa.
Future<List<Attachment>> pickAttachments(
  BuildContext context, {
  bool idOnly = false,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final onAndroid = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  final source = await showModalBottomSheet<_Source>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheet) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (i, s) in _Source.values.indexed)
              // Kamera inaonyeshwa kwenye Android tu.
              if ((s != _Source.camera || onAndroid) &&
                  (!idOnly ||
                      const [
                        _Source.image,
                        _Source.camera,
                        _Source.pdf,
                      ].contains(s)))
                ListTile(
                  leading: IconBadge(s.icon, accentAt(i)),
                  title: Text(s.label),
                  onTap: () => Navigator.pop(sheet, s),
                ),
          ],
        ),
      ),
    ),
  );
  if (source == null) return [];

  void warn(String text) =>
      messenger.showSnackBar(SnackBar(content: Text(text)));

  try {
    final picked = <Attachment>[];
    Future<void> add(
      String name,
      Future<int?> Function() length,
      Future<Uint8List> Function() read,
    ) async {
      final extension = name.split('.').last.toLowerCase();
      if (!source.extensions.contains(extension)) {
        warn('$name: aina hii ya faili hairuhusiwi.');
        return;
      }
      // Kagua ukubwa kabla ya kusoma faili lote kwenye memory.
      final size = await length();
      if (size != null && size > maxFileBytes) {
        warn('$name ni kubwa kuliko MB 20.');
        return;
      }
      final bytes = await read();
      if (bytes.length > maxFileBytes) {
        warn('$name ni kubwa kuliko MB 20.');
        return;
      }
      picked.add(Attachment(name, bytes));
    }

    if (source == _Source.camera) {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxWidth: 2400,
        imageQuality: 85,
      );
      if (photo != null) await add(photo.name, photo.length, photo.readAsBytes);
    } else {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: source.extensions,
      );
      for (final file in files) {
        await add(file.name, file.length, file.readAsBytes);
      }
    }
    return picked;
  } on PlatformException {
    warn('Imeshindikana kufungua faili. Kagua ruhusa za app.');
    return [];
  }
}

/// Faili moja: picha huonyeshwa, mengine hupata icon ya aina yake.
class AttachmentTile extends StatelessWidget {
  const AttachmentTile(this.file, {super.key, this.onRemove});
  final Attachment file;
  final VoidCallback? onRemove;

  (IconData, Color) get _style => switch (file.extension) {
    'pdf' => (Icons.picture_as_pdf_outlined, Tw.coral),
    'doc' ||
    'docx' ||
    'odt' ||
    'rtf' => (Icons.description_outlined, Tw.blue600),
    'ppt' || 'pptx' || 'odp' => (Icons.slideshow_outlined, Tw.purple),
    'xls' || 'xlsx' || 'ods' || 'csv' => (Icons.table_chart_outlined, Tw.green),
    _ => (Icons.insert_drive_file_outlined, Tw.slate500),
  };

  String get _size {
    final kb = file.bytes.length / 1024;
    return kb < 1024
        ? '${kb.ceil()} KB'
        : '${(kb / 1024).toStringAsFixed(1)} MB';
  }

  void _open(BuildContext context) {
    if (!_images.contains(file.extension)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kufungua hati ndani ya app kutaongezwa baadaye.'),
        ),
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (dialog) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(title: Text(file.name)),
          body: Center(
            child: InteractiveViewer(child: Image.memory(file.bytes)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final (icon, color) = _style;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: () => _open(context),
      leading: _images.contains(file.extension)
          ? ClipRRect(
              borderRadius: BorderRadius.circular(Tw.rounded),
              child: Image.memory(
                file.bytes,
                width: 48,
                height: 48,
                cacheWidth: 144,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    const IconBadge(Icons.broken_image_outlined, Tw.slate500),
              ),
            )
          : IconBadge(icon, color),
      title: Text(file.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Muted(_size),
      trailing: onRemove == null
          ? null
          : IconButton(
              tooltip: 'Ondoa faili',
              onPressed: onRemove,
              icon: const Icon(Icons.close),
            ),
    );
  }
}
