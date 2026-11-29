// This is the calculator page.
// The user enters the appliances and the conditions here,
// then presses CALCULATE to open the results page.

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'logic/solar_calculator.dart';
import 'models/appliance.dart';
import 'models/system_settings.dart';
import 'results_page.dart';
import 'widgets/add_appliance_sheet.dart';
import 'widgets/appliance_list.dart';
import 'widgets/settings_card.dart';

// StatefulWidget because the page changes (we add / delete appliances).
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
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

  // Remove one appliance from the list.
  void deleteAppliance(int index) {
    setState(() {
      appliances.removeAt(index);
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

    // Do the math.
    SolarResult result = SolarCalculator.calculate(appliances, settings);

    // Open the results page and send it the answer.
    // Navigator.push puts the new page on top; the back arrow comes back here.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ResultsPage(result: result, appliances: appliances);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // The orange bar at the top with the sun icon.
      // Flutter adds a back arrow by itself because we came from the home page.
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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The appliance list
            ApplianceList(
              appliances: appliances,
              onDelete: deleteAppliance,
              onAdd: openAddSheet,
            ),
            const SizedBox(height: 20),

            // The conditions
            SettingsCard(
              settings: settings,
              onChanged: () {
                setState(() {});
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
          ],
        ),
      ),
    );
  }
}
