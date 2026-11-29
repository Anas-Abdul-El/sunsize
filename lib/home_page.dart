// This is the only page of the app.
// It is one long scrolling page: inputs at the top, results at the bottom.

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'logic/solar_calculator.dart';
import 'models/appliance.dart';
import 'models/system_settings.dart';
import 'widgets/add_appliance_sheet.dart';
import 'widgets/appliance_list.dart';
import 'widgets/results_section.dart';
import 'widgets/settings_card.dart';

// StatefulWidget because the page changes (we add / delete appliances).
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Some example appliances so the page is not empty the first time.
  List<Appliance> appliances = [
    Appliance(name: 'Fridge', watts: 150, hoursPerDay: 10),
    Appliance(name: 'TV', watts: 100, hoursPerDay: 5),
    Appliance(name: 'Lights', watts: 60, hoursPerDay: 6),
    Appliance(name: 'Router', watts: 15, hoursPerDay: 24),
    Appliance(name: 'Laptop', watts: 65, hoursPerDay: 4),
  ];

  // Sun hours, backup days and voltage.
  SystemSettings settings = SystemSettings();

  // The answer of the calculator. It is null until we press CALCULATE.
  SolarResult? result;

  // Used to scroll the page down to the results.
  ScrollController scrollController = ScrollController();

  // Free the scroll controller when the page is closed.
  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  // Remove one appliance from the list.
  // We also clear the old result, because it is not correct anymore.
  void deleteAppliance(int index) {
    setState(() {
      appliances.removeAt(index);
      result = null;
    });
  }

  // Open the "Add appliance" sheet from the bottom.
  // "async" + "await" means: wait until the sheet is closed, then continue.
  void openAddSheet() async {
    Appliance? newAppliance = await showModalBottomSheet<Appliance>(
      context: context,
      isScrollControlled: true, // lets the sheet move up with the keyboard
      backgroundColor: Colors.white,
      builder: (context) {
        return const AddApplianceSheet();
      },
    );

    // If the user pressed "Add" (not just closed the sheet), add it to the list.
    if (newAppliance != null) {
      setState(() {
        appliances.add(newAppliance);
        result = null; // old result is not correct anymore
      });
    }
  }

  // Called when the user presses CALCULATE.
  void calculate() {
    // Hide the keyboard if it is open.
    FocusScope.of(context).unfocus();

    // If there are no appliances, tell the user with a small message.
    if (appliances.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one appliance first')),
      );
      return;
    }

    // Do the math and save the answer, so the results appear.
    setState(() {
      result = SolarCalculator.calculate(appliances, settings);
    });

    // Wait until the results are drawn, then scroll down to see them.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // The orange bar at the top with the sun icon.
      appBar: AppBar(
        backgroundColor: AppColors.sunOrange,
        foregroundColor: AppColors.darkText,
        title: const Row(
          children: [
            Icon(Icons.wb_sunny),
            SizedBox(width: 8),
            Text('SunSize', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),

      // SingleChildScrollView lets the whole page scroll up and down.
      body: SingleChildScrollView(
        controller: scrollController,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Part A: the appliance list
            ApplianceList(
              appliances: appliances,
              onDelete: deleteAppliance,
              onAdd: openAddSheet,
            ),
            const SizedBox(height: 20),

            // Part A: the conditions
            SettingsCard(
              settings: settings,
              onChanged: () {
                setState(() {
                  result = null; // settings changed, so calculate again
                });
              },
            ),
            const SizedBox(height: 16),

            // The big CALCULATE button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: calculate,
              child: const Text(
                'CALCULATE',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            // Part C: the results. We only show them after CALCULATE.
            if (result != null) ...[
              const SizedBox(height: 24),
              ResultsSection(result: result!, appliances: appliances),
            ],
          ],
        ),
      ),
    );
  }
}
