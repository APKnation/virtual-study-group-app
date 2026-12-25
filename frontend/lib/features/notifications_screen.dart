import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../widgets/common.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Arifa')),
      body: PageBody(
        maxWidth: 720,
        children: [
          if (state.unread > 0)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: state.markAllRead,
                child: const Text('Weka zote zimesomwa'),
              ),
            ),
          for (final n in state.notices)
            Panel(
              child: Row(
                children: [
                  IconBadge(
                    n.read
                        ? Icons.notifications_none
                        : Icons.notifications_active_outlined,
                    n.read ? Tw.slate500 : Tw.blue600,
                  ),
                  const SizedBox(width: Tw.s3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          n.title,
                          style: TextStyle(
                            fontWeight: n.read
                                ? FontWeight.w400
                                : FontWeight.w700,
                          ),
                        ),
                        Text(n.body),
                        Muted(n.time),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
