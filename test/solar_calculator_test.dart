// Unit tests for the SolarCalculator.
// Each test checks one formula with numbers we can do by hand.
// Run them with: flutter test

import 'package:flutter_test/flutter_test.dart';
import 'package:sunsize/logic/solar_calculator.dart';
import 'package:sunsize/models/appliance.dart';
import 'package:sunsize/models/system_settings.dart';

void main() {
  // The same 5 appliances shown in the proposal slides.
  List<Appliance> sampleAppliances() {
    return [
      Appliance(name: 'Fridge', watts: 150, hoursPerDay: 10), // 1500 Wh
      Appliance(name: 'TV', watts: 100, hoursPerDay: 5), // 500 Wh
      Appliance(name: 'Lights', watts: 60, hoursPerDay: 6), // 360 Wh
      Appliance(name: 'Router', watts: 15, hoursPerDay: 24), // 360 Wh
      Appliance(name: 'Laptop', watts: 65, hoursPerDay: 4), // 260 Wh
    ];
  }

  test('one appliance daily energy = watts x hours', () {
    Appliance tv = Appliance(name: 'TV', watts: 100, hoursPerDay: 5);
    expect(tv.dailyEnergy(), 500);
  });

  test('total daily energy adds all appliances', () {
    expect(SolarCalculator.totalDailyEnergy(sampleAppliances()), 2980);
  });

  test('total watts adds all appliances', () {
    expect(SolarCalculator.totalWatts(sampleAppliances()), 390);
  });

  test('panels: 2980 Wh with 5 sun hours needs 2 panels', () {
    // 2980 / 5 / 0.75 = 794.6 W  ->  794.6 / 400 = 1.98  ->  2 panels
    expect(SolarCalculator.panelsNeeded(2980, 5), 2);
  });

  test('battery: 2980 Wh, 1 day, 24 V needs 200 Ah', () {
    // 2980 * 1 / 0.8 = 3725 Wh  ->  3725 / 24 = 155 Ah  ->  round up to 200 Ah
    expect(SolarCalculator.batteryAhNeeded(2980, 1, 24), 200);
  });

  test('inverter: 390 W needs 1 kVA', () {
    // 390 * 1.25 = 487.5 W  ->  1 kVA
    expect(SolarCalculator.inverterKvaNeeded(390), 1);
  });

  test('empty list gives all zeros', () {
    SolarResult r = SolarCalculator.calculate([], SystemSettings());
    expect(r.dailyEnergyWh, 0);
    expect(r.panelCount, 0);
    expect(r.batteryAh, 0);
    expect(r.inverterKva, 0);
  });

  test('full calculate matches the proposal slide', () {
    SolarResult r = SolarCalculator.calculate(
      sampleAppliances(),
      SystemSettings(sunHours: 5, backupDays: 1, batteryVoltage: 24),
    );
    expect(r.dailyEnergyWh, 2980);
    expect(r.panelCount, 2);
    expect(r.panelWatts, 400);
    expect(r.batteryVoltage, 24);
    expect(r.batteryAh, 200);
    expect(r.inverterKva, 1);
  });
}
