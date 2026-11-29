// This widget shows the "CONDITIONS" part:
// sun hours, backup days, and the battery voltage (12V / 24V / 48V).

import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../models/system_settings.dart';

class SettingsCard extends StatelessWidget {
  // The current settings.
  final SystemSettings settings;

  // We call this every time the user changes something,
  // so the home page can save the new values.
  final VoidCallback onChanged;

  const SettingsCard({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section title
        const Text(
          'CONDITIONS',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 8),

        // Row 1: sun hours
        Row(
          children: [
            const Expanded(child: Text('Sun hours')),
            SizedBox(
              width: 80,
              child: TextFormField(
                initialValue: settings.sunHours.toInt().toString(),
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  isDense: true,
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: (text) {
                  // tryParse gives null if the text is not a number.
                  double? value = double.tryParse(text);
                  if (value != null && value > 0) {
                    settings.sunHours = value;
                    onChanged();
                  }
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Row 2: backup days
        Row(
          children: [
            const Expanded(child: Text('Backup days')),
            SizedBox(
              width: 80,
              child: TextFormField(
                initialValue: settings.backupDays.toString(),
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  isDense: true,
                  border: OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: (text) {
                  int? value = int.tryParse(text);
                  if (value != null && value > 0) {
                    settings.backupDays = value;
                    onChanged();
                  }
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Row 3: three buttons to choose the battery voltage.
        // SegmentedButton shows the chosen one in a different color.
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 12, label: Text('12V')),
            ButtonSegment(value: 24, label: Text('24V')),
            ButtonSegment(value: 48, label: Text('48V')),
          ],
          selected: {settings.batteryVoltage},
          showSelectedIcon: false,
          style: SegmentedButton.styleFrom(
            backgroundColor: Colors.white,
            selectedBackgroundColor: AppColors.darkTeal,
            selectedForegroundColor: Colors.white,
          ),
          onSelectionChanged: (newSelection) {
            settings.batteryVoltage = newSelection.first;
            onChanged();
          },
        ),
      ],
    );
  }
}
