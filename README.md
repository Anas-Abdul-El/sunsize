# SunSize ☀️

A simple Flutter app that tells you what solar system you need for your home.

You enter your appliances, how many sun hours you get, and how many backup days you want.
The app calculates the **solar panels**, the **battery** and the **inverter** you need.

No database, no internet, everything is calculated on the phone.

## How to use

1. On the home page press **START**.
2. Add your appliances with **+ Add appliance** (tap a chip like *Fridge* to fill typical watts).
3. Set **Sun hours**, **Backup days** and the battery voltage (12V / 24V / 48V).
4. Press **CALCULATE** to open the results page.

## The formulas

| What | Formula |
|------|---------|
| Daily use (Wh) | sum of `watts × hours` for every appliance |
| Panels | `daily Wh ÷ sun hours ÷ 0.75`, then ÷ 400 W, rounded up |
| Battery (Ah) | `daily Wh × backup days ÷ 0.8 ÷ voltage`, rounded up to 50 Ah |
| Inverter (kVA) | `total watts × 1.25 ÷ 1000`, rounded up |

- 0.75 = panels lose about 25% (heat, dust, wires)
- 0.8 = we only use 80% of the battery so it lives longer
- 1.25 = 25% extra because some devices pull more power when they start

## Project structure

```
lib/
  main.dart                  -> app starts here
  home_page.dart             -> welcome page with the START button
  calculator_page.dart       -> enter appliances and conditions
  results_page.dart          -> shows the calculated system
  app_colors.dart            -> all colors
  models/
    appliance.dart           -> Appliance class
    system_settings.dart     -> sun hours, backup days, voltage
  logic/
    solar_calculator.dart    -> all the formulas
  widgets/
    appliance_list.dart      -> list with delete buttons
    add_appliance_sheet.dart -> bottom sheet to add an appliance
    settings_card.dart       -> the conditions
    results_section.dart     -> result cards and energy bars
test/
  solar_calculator_test.dart -> unit tests for every formula
  app_test.dart              -> tests that press the buttons
```

## Run it

```bash
flutter pub get
flutter run
flutter test
```

CSCI410 Mobile Application – Project 1
