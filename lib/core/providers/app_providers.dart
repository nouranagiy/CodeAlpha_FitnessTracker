import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../features/profile/data/profile_provider.dart';
import '../localization/locale_provider.dart';
import '../theme/theme_mode_manager.dart';

class AppProviders extends StatelessWidget {
  final Widget child;

  const AppProviders({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeModeManager()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: child,
    );
  }
}
