// This widget shows the list of appliances.
// Each row has the name, "watts x hours", and a red X to delete it.
// Under the list there is the "+ Add appliance" button.

import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../models/appliance.dart';

class ApplianceList extends StatelessWidget {
  // The appliances to show.
  final List<Appliance> appliances;

  // Function to call when the user presses X on a row (we send the row number).
  final void Function(int index) onDelete;

  // Function to call when the user presses "+ Add appliance".
  final VoidCallback onAdd;

  const ApplianceList({
    super.key,
    required this.appliances,
    required this.onDelete,
    required this.onAdd,
  });

  // This helper removes ".0" so 150.0 shows as 150.
  String niceNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section title
        const Text(
          'YOUR APPLIANCES',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 8),

        // If the list is empty, show a small hint instead of nothing.
        if (appliances.isEmpty)
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'No appliances yet. Tap "+ Add appliance" to start.',
              style: TextStyle(color: AppColors.greyText),
            ),
          ),

        // One card for every appliance.
        // We use a for loop with an index so we know which row to delete.
        for (int i = 0; i < appliances.length; i++)
          Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 6),
            child: ListTile(
              dense: true,
              title: Text(
                appliances[i].name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${niceNumber(appliances[i].watts)} W × '
                '${niceNumber(appliances[i].hoursPerDay)} h',
              ),
              // The red X button
              trailing: IconButton(
                icon: const Icon(Icons.close, color: AppColors.red),
                onPressed: () {
                  onDelete(i);
                },
              ),
            ),
          ),

        const SizedBox(height: 6),

        // The "+ Add appliance" button
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.lightOrange,
            foregroundColor: AppColors.darkText,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: AppColors.sunOrange),
            ),
          ),
          onPressed: onAdd,
          child: const Text('+ Add appliance'),
        ),
      ],
    );
  }
}
