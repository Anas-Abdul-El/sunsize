// This file holds the SystemSettings class.
// These are the "conditions" the user picks under the appliance list.

class SystemSettings {
  // How many hours of strong sun we get per day (usually 4 to 6).
  double sunHours;

  // How many days the battery should keep the house running without sun.
  int backupDays;

  // The battery voltage: 12 V, 24 V or 48 V.
  int batteryVoltage;

  // Constructor with default values, so the page starts with normal numbers.
  SystemSettings({
    this.sunHours = 5,
    this.backupDays = 1,
    this.batteryVoltage = 24,
  });
}
