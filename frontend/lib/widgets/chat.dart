import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/models.dart';
import 'attachments.dart';
import 'common.dart';

/// Chat inayotumiwa na vikundi pamoja na msaidizi.
class ChatView extends StatefulWidget {
  const ChatView({
    super.key,
    required this.messages,
    required this.onSend,
    required this.hint,
    required this.empty,
    this.onAttach,
    this.footer,
  });

  /// Ikiwepo, inachukua nafasi ya sehemu ya kuandika.
  final Widget? footer;

  /// Ikiwepo, kitufe cha kuambatisha faili huonekana.
  final VoidCallback? onAttach;
  final List<Message> messages;
  final ValueChanged<String> onSend;
  final String hint;
  final String empty;

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _input.clear();
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.messages.length;
    return Column(
      children: [
        Expanded(
          child: count == 0
              ? EmptyState(widget.empty)
              // reverse: ujumbe mpya huonekana chini bila kusogeza kwa mkono.
              : ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.all(Tw.s4),
                  itemCount: count,
                  itemBuilder: (_, i) =>
                      _Bubble(widget.messages[count - 1 - i]),
                ),
        ),
        const Divider(),
        widget.footer ??
            ColoredBox(
              color: Tw.white,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(Tw.s3),
                  child: Row(
                    children: [
                      if (widget.onAttach != null)
                        IconButton(
                          tooltip: 'Ambatisha faili',
                          onPressed: widget.onAttach,
                          icon: const Icon(Icons.attach_file),
                        ),
                      Expanded(
                        child: TextField(
                          controller: _input,
                          minLines: 1,
                          maxLines: 4,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _send(),
                          decoration: InputDecoration(hintText: widget.hint),
                        ),
                      ),
                      const SizedBox(width: Tw.s2),
                      IconButton.filled(
                        tooltip: 'Tuma',
                        onPressed: _send,
                        icon: const Icon(Icons.send),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble(this.message);
  final Message message;

  @override
  Widget build(BuildContext context) => Align(
    alignment: message.mine ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      constraints: const BoxConstraints(maxWidth: 480),
      margin: const EdgeInsets.only(top: Tw.s2),
      padding: const EdgeInsets.all(Tw.s3),
      decoration: BoxDecoration(
        color: message.mine ? Tw.blue50 : Tw.white,
        border: Border.all(color: message.mine ? Tw.blue100 : Tw.slate200),
        borderRadius: BorderRadius.circular(Tw.roundedLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message.author,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: Tw.blue700,
            ),
          ),
          if (message.authorInfo != null) Muted(message.authorInfo!),
          const SizedBox(height: Tw.s1),
          if (message.file != null)
            AttachmentTile(message.file!)
          else
            Text(message.text),
          const SizedBox(height: Tw.s1),
          Muted(message.time),
        ],
      ),
    ),
  );
}
