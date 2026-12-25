import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/models.dart';
import '../widgets/chat.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final _messages = <Message>[];

  void _ask(String text) => setState(() {
    _messages
      ..add(Message('Wewe', text, '', mine: true))
      // Jibu la mfano. API ya AI iitwe kupitia backend (usiweke key kwenye app).
      ..add(
        const Message(
          'Msaidizi (onyesho)',
          'Msaidizi wa AI bado haujaunganishwa. Backend ikiwa tayari utapata jibu hapa.',
          '',
        ),
      );
  });

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        width: double.infinity,
        color: Tw.blue50,
        padding: const EdgeInsets.all(Tw.s3),
        child: const Text(
          'Toleo la onyesho: majibu si ya AI halisi.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Tw.blue900),
        ),
      ),
      Expanded(
        child: ChatView(
          messages: _messages,
          onSend: _ask,
          hint: 'Uliza swali la somo lako',
          empty: 'Uliza chochote kuhusu masomo yako.',
        ),
      ),
    ],
  );
}
