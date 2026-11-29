// This widget shows the answers after pressing CALCULATE:
// - four cards: Daily use, Panels, Battery, Inverter
// - a bar chart that shows which appliance uses the most energy

import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../logic/solar_calculator.dart';
import '../models/appliance.dart';

class ResultsSection extends StatelessWidget {
  // The answers from the calculator.
  final SolarResult result;

  // The appliances, needed for the bar chart.
  final List<Appliance> appliances;

  const ResultsSection({
    super.key,
    required this.result,
    required this.appliances,
  });

  @override
  Widget build(BuildContext context) {
    // Convert Wh to kWh (1 kWh = 1000 Wh) and keep 2 numbers after the dot.
    String dailyKwh = (result.dailyEnergyWh / 1000).toStringAsFixed(2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'YOUR SYSTEM',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 8),

        // The four cards: two rows with two cards in each row.
        Row(
          children: [
            ResultCard(
              icon: Icons.bolt,
              iconColor: AppColors.darkText,
              title: 'Daily use',
              value: '$dailyKwh kWh',
            ),
            const SizedBox(width: 8),
            ResultCard(
              icon: Icons.solar_power,
              iconColor: AppColors.sunOrange,
              title: 'Panels',
              value: '${result.panelCount} × ${result.panelWatts} W',
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ResultCard(
              icon: Icons.battery_charging_full,
              iconColor: AppColors.teal,
              title: 'Battery',
              value: '${result.batteryVoltage} V ${result.batteryAh} Ah',
            ),
            const SizedBox(width: 8),
            ResultCard(
              icon: Icons.power,
              iconColor: AppColors.red,
              title: 'Inverter',
              value: '${result.inverterKva} kVA',
            ),
          ],
        ),
        const SizedBox(height: 20),

        const Text(
          'ENERGY BY APPLIANCE',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 8),

        // One bar for every appliance.
        for (Appliance a in appliances) energyBar(a),
      ],
    );
  }

  // Makes one row of the bar chart: name on the left, colored bar on the right.
  Widget energyBar(Appliance appliance) {
    // How big is this appliance compared to the total? (a number from 0 to 1)
    double part = 0;
    if (result.dailyEnergyWh > 0) {
      part = appliance.dailyEnergy() / result.dailyEnergyWh;
    }

    // Percent to show at the end of the bar, for example "50%".
    String percent = '${(part * 100).round()}%';

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          // Name (fixed width so all bars start at the same place)
          SizedBox(
            width: 80,
            child: Text(appliance.name, overflow: TextOverflow.ellipsis),
          ),
          // The bar. LinearProgressIndicator is a ready bar from Flutter.
          Expanded(
            child: LinearProgressIndicator(
              value: part,
              minHeight: 14,
              color: AppColors.teal,
              backgroundColor: Colors.white,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            child: Text(percent, textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}

// One small white card with an icon, a title and a value.
class ResultCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String value;

  const ResultCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    // Expanded makes the two cards in a row take the same width.
    return Expanded(
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Round colored circle with the icon inside
              CircleAvatar(
                radius: 16,
                backgroundColor: iconColor,
                child: Icon(icon, color: Colors.white, size: 18),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(color: AppColors.greyText, fontSize: 12),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
