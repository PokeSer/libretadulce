import 'package:flutter_test/flutter_test.dart';
import 'package:libretadulce/models/insulin_settings.dart';
import 'package:libretadulce/models/meal_type.dart';

void main() {
  group('InsulinSettings.calculateMealBolus', () {
    test('should calculate bolus using base ratio', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
      );

      // 50g carbs = 5 raciones, ratio 1.0 -> 5.0 bolus
      final bolus = settings.calculateMealBolus(50.0);

      expect(bolus, 5.0);
    });

    test('should use meal-specific ratio when provided', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        ratioDesayuno: 1.5,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
      );

      final bolusBase = settings.calculateMealBolus(50.0);
      final bolusDesayuno = settings.calculateMealBolus(
        50.0,
        mealType: MealType.desayuno,
      );

      expect(bolusBase, 5.0);
      expect(bolusDesayuno, 7.5);
    });

    test('should fall back to base ratio when meal ratio is null', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
      );

      final bolus = settings.calculateMealBolus(
        50.0,
        mealType: MealType.cena,
      );

      expect(bolus, 5.0);
    });

    test('should return 0 for 0 carbs', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
      );

      expect(settings.calculateMealBolus(0.0), 0.0);
    });
  });

  group('InsulinSettings.calculateCorrection', () {
    const settings = InsulinSettings(
      ratioBase: 1.0,
      factorCorreccion: 50.0,
      glucosaObjetivo: 100.0,
    );

    test('should return 0 when glucose is at target', () {
      expect(settings.calculateCorrection(100.0), 0.0);
    });

    test('should return 0 when glucose is below target', () {
      expect(settings.calculateCorrection(80.0), 0.0);
    });

    test('should calculate correction when above target', () {
      // (150 - 100) / 50 = 1.0
      expect(settings.calculateCorrection(150.0), 1.0);
    });

    test('should handle fractional corrections', () {
      // (130 - 100) / 50 = 0.6
      expect(settings.calculateCorrection(130.0), closeTo(0.6, 0.001));
    });
  });

  group('InsulinSettings.roundBolus', () {
    test('should round to nearest integer when no half units', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
        supportsHalfUnits: false,
      );

      expect(settings.roundBolus(4.3), 4.0);
      expect(settings.roundBolus(4.7), 5.0);
      expect(settings.roundBolus(4.5), 5.0);
    });

    test('should round to nearest 0.5 when half units supported', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
        supportsHalfUnits: true,
      );

      expect(settings.roundBolus(4.3), 4.5);
      expect(settings.roundBolus(4.7), 4.5);
      expect(settings.roundBolus(4.8), 5.0);
    });

    test('should round down when roundBolusDown is true', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
        supportsHalfUnits: true,
        roundBolusDown: true,
      );

      expect(settings.roundBolus(4.7), 4.5);
      expect(settings.roundBolus(4.3), 4.0);
    });

    test('should round down to integer when no half units and roundDown', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
        supportsHalfUnits: false,
        roundBolusDown: true,
      );

      expect(settings.roundBolus(4.7), 4.0);
      expect(settings.roundBolus(4.3), 4.0);
    });
  });

  group('InsulinSettings glucose unit conversion', () {
    // Glucose is ALWAYS persisted in mg/dL. When the user works in mmol/L,
    // input is converted to mg/dL on write (toStoredGlucoseUnit) and back to
    // mmol/L on read (fromStoredGlucoseUnit).

    test('converts mmol/L input to stored mg/dL when usesMmolL is true', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
        usesMmolL: true,
      );

      // 10.0 mmol/L × 18.018 ≈ 180.18 mg/dL
      expect(settings.toStoredGlucoseUnit(10.0), closeTo(180.18, 0.01));
    });

    test('does not convert when usesMmolL is false (already mg/dL)', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
        usesMmolL: false,
      );

      expect(settings.toStoredGlucoseUnit(180.0), 180.0);
    });

    test('reads stored mg/dL back into the mmol/L display unit', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
        usesMmolL: true,
      );

      // 180.18 mg/dL / 18.018 ≈ 10.0 mmol/L
      expect(settings.fromStoredGlucoseUnit(180.18), closeTo(10.0, 0.01));
    });

    test('write then read round-trips to the original display value', () {
      const settings = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 50.0,
        glucosaObjetivo: 100.0,
        usesMmolL: true,
      );

      final stored = settings.toStoredGlucoseUnit(7.5);
      expect(settings.fromStoredGlucoseUnit(stored), closeTo(7.5, 0.001));
    });
  });

  group('InsulinSettings.fromFirestore', () {
    test('should parse all fields', () {
      final data = {
        'ratioBase': 1.5,
        'ratioDesayuno': 2.0,
        'factorCorreccion': 40.0,
        'glucosaObjetivo': 110.0,
        'supportsHalfUnits': false,
        'roundBolusDown': true,
        'usesMmolL': true,
      };

      final settings = InsulinSettings.fromFirestore(data);

      expect(settings.ratioBase, 1.5);
      expect(settings.ratioDesayuno, 2.0);
      expect(settings.factorCorreccion, 40.0);
      expect(settings.glucosaObjetivo, 110.0);
      expect(settings.supportsHalfUnits, false);
      expect(settings.roundBolusDown, true);
      expect(settings.usesMmolL, true);
    });

    test('should handle missing optional fields', () {
      final data = {
        'ratioBase': 1.0,
        'factorCorreccion': 50.0,
        'glucosaObjetivo': 100.0,
      };

      final settings = InsulinSettings.fromFirestore(data);

      expect(settings.ratioDesayuno, isNull);
      expect(settings.ratioMediaManana, isNull);
      expect(settings.supportsHalfUnits, true);
      expect(settings.roundBolusDown, false);
      expect(settings.usesMmolL, false);
    });
  });

  group('InsulinSettings.copyWith', () {
    const settings = InsulinSettings(
      ratioBase: 1.0,
      ratioDesayuno: 1.5,
      factorCorreccion: 50.0,
      glucosaObjetivo: 100.0,
    );

    test('should keep values when no changes', () {
      final copy = settings.copyWith();

      expect(copy.ratioBase, settings.ratioBase);
      expect(copy.ratioDesayuno, settings.ratioDesayuno);
    });

    test('should clear meal ratio when clearFlag is true', () {
      final copy = settings.copyWith(clearRatioDesayuno: true);

      expect(copy.ratioDesayuno, isNull);
      expect(copy.ratioBase, settings.ratioBase);
    });
  });

  group('InsulinSettings.convertGlucoseUnit', () {
    test('converts mg/dL to mmol/L and back', () {
      final mmol = InsulinSettings.convertGlucoseUnit(100, toMmol: true);
      expect(mmol, closeTo(5.55, 0.01));
      expect(InsulinSettings.convertGlucoseUnit(mmol, toMmol: false),
          closeTo(100, 1e-9));
    });

    test('correction is equivalent after converting target and factor', () {
      const mgdl = InsulinSettings(
        ratioBase: 1.0,
        factorCorreccion: 40.0,
        glucosaObjetivo: 100.0,
      );
      final mmol = mgdl.copyWith(
        usesMmolL: true,
        factorCorreccion:
            InsulinSettings.convertGlucoseUnit(40, toMmol: true),
        glucosaObjetivo:
            InsulinSettings.convertGlucoseUnit(100, toMmol: true),
      );
      // 180 mg/dL == ~9.99 mmol/L -> (180-100)/40 = 2 units in both units.
      expect(mgdl.calculateCorrection(180), closeTo(2.0, 1e-9));
      expect(
        mmol.calculateCorrection(
            InsulinSettings.convertGlucoseUnit(180, toMmol: true)),
        closeTo(2.0, 1e-9),
      );
    });
  });
}
