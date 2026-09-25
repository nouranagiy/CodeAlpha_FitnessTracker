import 'package:flutter/material.dart';

import '../app_drawer.dart';
import 'drawer_toggle_button.dart';

/// Shared scaffold for every primary destination, providing the side drawer
/// and a consistent app bar with a drawer toggle.
class AppPageScaffold extends StatelessWidget {
  final AppSection section;
  final String title;
  final VoidCallback onSectionChanged;
  final List<Widget> actions;
  final Widget body;
  final Widget? floatingActionButton;

  const AppPageScaffold({
    super.key,
    required this.section,
    required this.title,
    required this.onSectionChanged,
    required this.body,
    this.actions = const [],
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(currentSection: section, onChanged: onSectionChanged),
      appBar: AppBar(
        leading: const DrawerToggleButton(),
        title: Text(title),
        actions: actions,
      ),
      floatingActionButton: floatingActionButton,
      body: body,
    );
  }
}
