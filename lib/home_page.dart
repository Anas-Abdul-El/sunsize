// This is the home page: the first page the user sees when the app opens.
// It shows the app name, a short explanation, and a START button
// that opens the calculator page.

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'calculator_page.dart';

// StatelessWidget because nothing on this page changes.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // SafeArea keeps our content away from the phone notch and status bar.
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),

              // Big orange circle with a sun inside
              const CircleAvatar(
                radius: 60,
                backgroundColor: AppColors.sunOrange,
                child: Icon(Icons.wb_sunny, size: 70, color: Colors.white),
              ),
              const SizedBox(height: 20),

              // App name
              const Text(
                'SunSize',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
              const SizedBox(height: 8),

              // Short sentence that explains the app
              const Text(
                'Find the solar panels, battery and inverter your home needs.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: AppColors.greyText),
              ),
              const SizedBox(height: 32),

              // The 3 steps to use the app
              stepCard(Icons.kitchen, '1. Add your appliances'),
              stepCard(Icons.wb_twilight, '2. Set sun hours and backup days'),
              stepCard(Icons.calculate, '3. Press Calculate to see your system'),
              const SizedBox(height: 32),

              // START button: opens the calculator page
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return const CalculatorPage();
                      },
                    ),
                  );
                },
                child: const Text(
                  'START',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Makes one white card with an icon and a text (used for the 3 steps).
  Widget stepCard(IconData icon, String text) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppColors.sunOrange),
        title: Text(text),
      ),
    );
  }
}
