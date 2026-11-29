// This is the sheet that slides up from the bottom when we press "+ Add appliance".
// The user can tap a quick chip (Fridge, TV, ...) to fill typical watts,
// type a name and watts, and pick the hours per day with a slider.
// When the user presses "Add", we close the sheet and send back the new Appliance.

import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../models/appliance.dart';

class AddApplianceSheet extends StatefulWidget {
  const AddApplianceSheet({super.key});

  @override
  State<AddApplianceSheet> createState() => _AddApplianceSheetState();
}

class _AddApplianceSheetState extends State<AddApplianceSheet> {
  // Typical watts of common appliances (name -> watts).
  final Map<String, int> quickPicks = {
    'Fridge': 150,
    'TV': 100,
    'Fan': 75,
    'AC': 1200,
    'Laptop': 65,
    'Pump': 750,
  };

  // Controllers let us read and change the text inside the text fields.
  final TextEditingController nameController = TextEditingController();
  final TextEditingController wattsController = TextEditingController();

  // Hours per day chosen with the slider.
  double hours = 8;

  // Which quick chip is selected (null = none).
  String? selectedChip;

  // Text to show when the input is wrong.
  String errorText = '';

  // When we close the sheet we must free the controllers.
  @override
  void dispose() {
    nameController.dispose();
    wattsController.dispose();
    super.dispose();
  }

  // Called when a quick chip is tapped: fill the name and the watts.
  void pickChip(String name) {
    setState(() {
      selectedChip = name;
      nameController.text = name;
      wattsController.text = quickPicks[name].toString();
    });
  }

  // Called when "Add" is pressed: check the input, then send it back.
  void addPressed() {
    String name = nameController.text.trim();
    double? watts = double.tryParse(wattsController.text);

    // Simple checks so we do not add wrong data.
    if (name.isEmpty) {
      setState(() {
        errorText = 'Please enter a name';
      });
      return;
    }
    if (watts == null || watts <= 0) {
      setState(() {
        errorText = 'Please enter watts (a number bigger than 0)';
      });
      return;
    }

    // Everything is OK: close the sheet and return the new appliance.
    Appliance newAppliance = Appliance(
      name: name,
      watts: watts,
      hoursPerDay: hours,
    );
    Navigator.pop(context, newAppliance);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // This bottom padding moves the sheet up when the keyboard opens.
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // the sheet is only as tall as needed
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Add appliance',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 12),

          // The quick-pick chips. Wrap puts them on more lines if needed.
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (String name in quickPicks.keys)
                ChoiceChip(
                  label: Text(name),
                  selected: selectedChip == name,
                  selectedColor: AppColors.lightOrange,
                  onSelected: (_) {
                    pickChip(name);
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),

          // Name field
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          // Watts field (numbers only keyboard)
          TextField(
            controller: wattsController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Watts',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          // Hours per day slider (from 1 to 24 hours)
          Text('Hours/day: ${hours.toInt()}'),
          Slider(
            value: hours,
            min: 1,
            max: 24,
            divisions: 23, // so it jumps by 1 hour
            activeColor: AppColors.sunOrange,
            label: hours.toInt().toString(),
            onChanged: (value) {
              setState(() {
                hours = value;
              });
            },
          ),

          // Show the error in red if there is one.
          if (errorText.isNotEmpty)
            Text(errorText, style: const TextStyle(color: AppColors.red)),
          const SizedBox(height: 8),

          // The Add button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.teal,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: addPressed,
            child: const Text('ADD'),
          ),
        ],
      ),
    );
  }
}
