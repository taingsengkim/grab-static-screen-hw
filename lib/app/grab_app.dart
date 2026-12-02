import 'package:flutter/material.dart';

import 'package:grab/features/home/presentation/screens/grab_home_screen.dart';

import 'theme/grab_colors.dart';

class GrabApp extends StatelessWidget {
  const GrabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: GrabColors.pine,
          surface: GrabColors.paper,
        ),
        scaffoldBackgroundColor: GrabColors.paper,
      ),
      home: const GrabHomeScreen(),
    );
  }
}
