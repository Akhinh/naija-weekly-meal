import 'package:flutter/material.dart';
import 'screens/home_shell.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

class NaijaMealsApp extends StatelessWidget {
  final AppState state;
  const NaijaMealsApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) => MaterialApp(
      title: 'Naija Meals',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE9E5D8),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: child,
          ),
        ),
      ),
      home: HomeShell(state: state),
    );
}
