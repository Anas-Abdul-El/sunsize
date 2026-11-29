// This file holds the Appliance class.
// An appliance is any device in the house that uses electricity (fridge, TV, ...).

class Appliance {
  // The name of the appliance, for example "Fridge".
  String name;

  // How much power the appliance uses, in watts (W).
  double watts;

  // How many hours per day the appliance is turned on.
  double hoursPerDay;

  // Constructor: we must give a name, watts and hours when we create an appliance.
  Appliance({
    required this.name,
    required this.watts,
    required this.hoursPerDay,
  });

  // Energy used in one day, in watt-hours (Wh).
  // Example: a 100 W TV used 5 hours = 100 * 5 = 500 Wh.
  double dailyEnergy() {
    return watts * hoursPerDay;
  }
}
