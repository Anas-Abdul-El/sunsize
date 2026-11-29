// This page shows the results of the calculation.
// It gets the answer from the calculator page and just shows it.

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'logic/solar_calculator.dart';
import 'models/appliance.dart';
import 'widgets/results_section.dart';

// StatelessWidget because this page only shows data, it does not change it.
class ResultsPage extends StatelessWidget {
  // The answer of the calculator.
  final SolarResult result;

  // The appliances, needed for the energy bars.
  final List<Appliance> appliances;

  const ResultsPage({
    super.key,
    required this.result,
    required this.appliances,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // Top bar. The back arrow is added by Flutter automatically.
      appBar: AppBar(
        backgroundColor: AppColors.sunOrange,
        foregroundColor: AppColors.darkText,
        title: const Text(
          'Your Results',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The four cards and the energy bars.
            ResultsSection(result: result, appliances: appliances),
            const SizedBox(height: 24),

            // Button to go back and change the inputs.
            // Navigator.pop closes this page and shows the page under it.
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.darkTeal,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.edit),
              label: const Text('EDIT APPLIANCES'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
