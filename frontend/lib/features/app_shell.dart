import 'package:flutter/material.dart';

import '../core/tokens.dart';
import 'assistant_screen.dart';
import 'groups_screen.dart';
import 'home_screen.dart';
import 'library_screen.dart';
import 'profile_screen.dart';
import 'progress_screen.dart';
import 'quiz_screen.dart';

typedef _Destination = ({String label, IconData icon, Widget page});

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  List<_Destination> get _pages => [
    (
      label: 'Mwanzo',
      icon: Icons.home_outlined,
      page: HomeScreen(onNavigate: _go),
    ),
    (label: 'Vikundi', icon: Icons.groups_outlined, page: const GroupsScreen()),
    (
      label: 'Maktaba',
      icon: Icons.menu_book_outlined,
      page: const LibraryScreen(),
    ),
    (
      label: 'Majaribio',
      icon: Icons.quiz_outlined,
      page: const QuizListScreen(),
    ),
    (
      label: 'Msaidizi',
      icon: Icons.auto_awesome_outlined,
      page: const AssistantScreen(),
    ),
    (
      label: 'Maendeleo',
      icon: Icons.insights_outlined,
      page: const ProgressScreen(),
    ),
    (label: 'Wasifu', icon: Icons.person_outline, page: const ProfileScreen()),
  ];

  /// Simu: vitu 4 + "Zaidi" kwa vilivyobaki.
  Future<void> _more(List<_Destination> pages) async {
    final picked = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 4; i < pages.length; i++)
              ListTile(
                leading: Icon(pages[i].icon),
                title: Text(pages[i].label),
                selected: i == _index,
                onTap: () => Navigator.pop(sheet, i),
              ),
          ],
        ),
      ),
    );
    if (picked != null && mounted) _go(picked);
  }

  @override
  Widget build(BuildContext context) {
    final pages = _pages;
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= Tw.md;

    final body = AnimatedSwitcher(
      duration: motion(context),
      child: KeyedSubtree(key: ValueKey(_index), child: pages[_index].page),
    );

    return Scaffold(
      // Mwanzo una header yake kubwa ya bluu.
      appBar: _index == 0 ? null : AppBar(title: Text(pages[_index].label)),
      body: wide
          ? Row(
              children: [
                // Scroll ili menu isikatike kwenye skrini fupi.
                LayoutBuilder(
                  builder: (context, box) => SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: box.maxHeight),
                      child: IntrinsicHeight(
                        child: NavigationRail(
                          backgroundColor: Tw.white,
                          indicatorColor: Tw.blue50,
                          extended: width >= Tw.lg,
                          labelType: width >= Tw.lg
                              ? null
                              : NavigationRailLabelType.all,
                          selectedIndex: _index,
                          onDestinationSelected: _go,
                          destinations: [
                            for (final p in pages)
                              NavigationRailDestination(
                                icon: Icon(p.icon),
                                label: Text(p.label),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            )
          : body,
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _index < 4 ? _index : 4,
              onDestinationSelected: (i) => i < 4 ? _go(i) : _more(pages),
              destinations: [
                for (final p in pages.take(4))
                  NavigationDestination(icon: Icon(p.icon), label: p.label),
                const NavigationDestination(
                  icon: Icon(Icons.more_horiz),
                  label: 'Zaidi',
                ),
              ],
            ),
    );
  }
}
