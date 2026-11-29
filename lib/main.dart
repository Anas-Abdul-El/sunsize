// The app starts here.
// main() runs first and shows the SunSizeApp widget.

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'home_page.dart';

void main() {
  runApp(const SunSizeApp());
}

// The root widget of the app. It sets the title, the colors and the first page.
class SunSizeApp extends StatelessWidget {
  const SunSizeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SunSize',
      debugShowCheckedModeBanner: false, // hide the "DEBUG" ribbon
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.sunOrange),
      ),
      home: const HomePage(), // the first page we see
    );
  }
}
