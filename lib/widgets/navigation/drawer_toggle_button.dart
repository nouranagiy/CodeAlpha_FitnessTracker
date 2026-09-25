import 'package:flutter/material.dart';

/// Opens the nearest [Scaffold]'s drawer.
///
/// Must be a separate widget so its `BuildContext` is a descendant of the
/// `Scaffold`; `Scaffold.of` fails when called from the widget that builds it.
class DrawerToggleButton extends StatelessWidget {
  const DrawerToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: Scaffold.of(context).openDrawer,
      tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
      icon: const Icon(Icons.menu_rounded),
    );
  }
}
