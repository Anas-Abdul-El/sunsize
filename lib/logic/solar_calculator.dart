// This file has all the math of the app.
// It takes the appliances and the settings, and tells us
// how many panels, how big a battery and how big an inverter we need.

import '../models/appliance.dart';
import '../models/system_settings.dart';

// A small class that keeps all the answers together.
class SolarResult {
  final double dailyEnergyWh; // total energy used per day (Wh)
  final int panelCount; // how many solar panels
  final int panelWatts; // the size of one panel (W)
  final int batteryVoltage; // battery voltage (V)
  final int batteryAh; // battery capacity (Ah)
  final int inverterKva; // inverter size (kVA)

  SolarResult({
    required this.dailyEnergyWh,
    required this.panelCount,
    required this.panelWatts,
    required this.batteryVoltage,
    required this.batteryAh,
    required this.inverterKva,
  });
}

class SolarCalculator {
  // We use 400 W panels because they are common in shops.
  static const int panelWatts = 400;

  // Panels never give 100%: dust, heat and wires lose some power.
  // So we say they give only 75% of their label.
  static const double panelEfficiency = 0.75;

  // We should not empty a battery fully, it damages it.
  // We only use 80% of the battery.
  static const double batteryDepth = 0.8;

  // Batteries are sold in steps of 50 Ah (50, 100, 150, 200 ...).
  static const int batteryStep = 50;

  // The inverter should be a bit bigger than the load (25% extra),
  // because some devices pull more power when they start.
  static const double inverterSafety = 1.25;

  // Step 1: add the daily energy of all appliances (Wh).
  static double totalDailyEnergy(List<Appliance> appliances) {
    double total = 0;
    for (Appliance a in appliances) {
      total = total + a.dailyEnergy();
    }
    return total;
  }

  // Step 2: add the watts of all appliances (if they all run at the same time).
  static double totalWatts(List<Appliance> appliances) {
    double total = 0;
    for (Appliance a in appliances) {
      total = total + a.watts;
    }
    return total;
  }

  // Step 3: how many panels do we need?
  // panels power needed = daily energy / sun hours / efficiency
  static int panelsNeeded(double dailyEnergyWh, double sunHours) {
    if (dailyEnergyWh <= 0 || sunHours <= 0) {
      return 0; // nothing to power, or no sun
    }
    double neededWatts = dailyEnergyWh / sunHours / panelEfficiency;
    // ceil() rounds up, because we cannot buy half a panel.
    return (neededWatts / panelWatts).ceil();
  }

  // Step 4: how big must the battery be (in Ah)?
  // battery Wh = daily energy * backup days / depth
  // battery Ah = battery Wh / voltage
  static int batteryAhNeeded(double dailyEnergyWh, int backupDays, int voltage) {
    if (dailyEnergyWh <= 0 || backupDays <= 0 || voltage <= 0) {
      return 0;
    }
    double batteryWh = dailyEnergyWh * backupDays / batteryDepth;
    double ah = batteryWh / voltage;
    // Round up to the next battery size in the shop (step of 50 Ah).
    return (ah / batteryStep).ceil() * batteryStep;
  }

  // Step 5: how big must the inverter be (in kVA)?
  static int inverterKvaNeeded(double totalWatts) {
    if (totalWatts <= 0) {
      return 0;
    }
    double neededWatts = totalWatts * inverterSafety;
    // 1 kVA is about 1000 W. Round up to a whole number.
    return (neededWatts / 1000).ceil();
  }

  // This puts all the steps together and returns one SolarResult.
  static SolarResult calculate(
    List<Appliance> appliances,
    SystemSettings settings,
  ) {
    double daily = totalDailyEnergy(appliances);
    double watts = totalWatts(appliances);

    return SolarResult(
      dailyEnergyWh: daily,
      panelCount: panelsNeeded(daily, settings.sunHours),
      panelWatts: panelWatts,
      batteryVoltage: settings.batteryVoltage,
      batteryAh: batteryAhNeeded(
        daily,
        settings.backupDays,
        settings.batteryVoltage,
      ),
      inverterKva: inverterKvaNeeded(watts),
    );
  }
}
