import 'package:flutter/material.dart';

import 'screens/counter_screen.dart';

enum _ColorTheme {
  purple('Purple', Colors.deepPurple, Brightness.light),
  teal('Teal', Colors.teal, Brightness.light),
  darkBlue('Dark blue', Colors.blue, Brightness.dark);

  const _ColorTheme(this.label, this.seedColor, this.brightness);

  final String label;
  final Color seedColor;
  final Brightness brightness;
}

class CounterDemoApp extends StatefulWidget {
  const CounterDemoApp({super.key});

  @override
  State<CounterDemoApp> createState() => _CounterDemoAppState();
}

class _CounterDemoAppState extends State<CounterDemoApp> {
  _ColorTheme _selectedTheme = _ColorTheme.purple;

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _selectedTheme.seedColor,
      brightness: _selectedTheme.brightness,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: colorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.brightness == Brightness.dark
              ? colorScheme.primaryContainer
              : colorScheme.inversePrimary,
          foregroundColor: colorScheme.brightness == Brightness.dark
              ? colorScheme.onPrimaryContainer
              : colorScheme.onSurface,
        ),
      ),
      home: CounterScreen(
        title: 'Flutter Demo Home Page',
        actions: [
          PopupMenuButton<_ColorTheme>(
            icon: const Icon(Icons.palette_outlined),
            tooltip: 'Change theme',
            initialValue: _selectedTheme,
            onSelected: (theme) => setState(() => _selectedTheme = theme),
            itemBuilder: (context) => [
              for (final theme in _ColorTheme.values)
                PopupMenuItem(value: theme, child: Text(theme.label)),
            ],
          ),
        ],
      ),
    );
  }
}
