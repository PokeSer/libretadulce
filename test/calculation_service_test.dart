import 'package:flutter_test/flutter_test.dart';
import 'package:libretadulce/services/calculation_service.dart';
import 'package:libretadulce/models/insulin_settings.dart';
import 'package:libretadulce/models/meal_type.dart';

void main() {
  group('CalculationService', () {
    // ── carbsFromGrams ──
    group('carbsFromGrams', () {
      test('standard case', () {
        // carbs = (carbsPer100g / 100) × grams
        // (50 / 100) × 200 = 100
        expect(CalculationService.carbsFromGrams(50, 200), 100.0);
      });

      test('zero grams returns zero', () {
        expect(CalculationService.carbsFromGrams(50, 0), 0.0);
      });

      test('zero carbsPer100g returns zero', () {
        expect(CalculationService.carbsFromGrams(0, 200), 0.0);
      });
    });

    // ── rationsFromCarbs ──
    group('rationsFromCarbs', () {
      test('standard case', () {
        // rations = carbs / 10
        expect(CalculationService.rationsFromCarbs(100), 10.0);
      });

      test('zero carbs returns zero', () {
        expect(CalculationService.rationsFromCarbs(0), 0.0);
      });
    });

    // ── carbsFromRations ──
    group('carbsFromRations', () {
      test('round-trip inverse of rationsFromCarbs', () {
        const originalCarbs = 75.0;
        final rations = CalculationService.rationsFromCarbs(originalCarbs);
        final backToCarbs = CalculationService.carbsFromRations(rations);
        expect(backToCarbs, originalCarbs);
      });

      test('standard case', () {
        // carbs = rations × 10
        expect(CalculationService.carbsFromRations(3.5), 35.0);
      });
    });

    // ── gramsFromCarbs ──
    group('gramsFromCarbs', () {
      test('standard case', () {
        // grams = (targetCarbs × 100) / carbsPer100g
        // (50 × 100) / 25 = 200
        expect(CalculationService.gramsFromCarbs(50, 25), 200.0);
      });

      test('guard when carbsPer100g == 0 returns 0', () {
        expect(CalculationService.gramsFromCarbs(50, 0), 0.0);
      });

      test('guard when carbsPer100g < 0 returns 0', () {
        expect(CalculationService.gramsFromCarbs(50, -5), 0.0);
      });
    });

    // ── macroFromGrams ──
    group('macroFromGrams', () {
      test('standard case', () {
        // total = (per100g / 100) × grams
        // (10 / 100) × 300 = 30
        expect(CalculationService.macroFromGrams(10, 300), 30.0);
      });
    });

    // ── calculateTotalBolus ──
    group('calculateTotalBolus', () {
      final settings = const InsulinSettings(
        ratioBase: 10,
        factorCorreccion: 50,
        glucosaObjetivo: 100,
        supportsHalfUnits: true,
      );

      test('with glucose correction', () {
        // mealBolus: (carbs / 10) × ratio
        //   rations = 60 / 10 = 6
        //   mealBolus = 6 × 10 = 60
        // correction: (180 - 100) / 50 = 1.6
        // total = 60 + 1.6 = 61.6
        // rounded (half unit) = 61.5
        final result = CalculationService.calculateTotalBolus(
          settings: settings,
          totalCarbs: 60,
          mealType: MealType.almuerzo,
          glucose: 180,
        );
        expect(result, 61.5);
      });

      test('without glucose correction', () {
        // mealBolus: (60 / 10) × 10 = 60, rounded = 60
        final result = CalculationService.calculateTotalBolus(
          settings: settings,
          totalCarbs: 60,
          mealType: MealType.almuerzo,
          glucose: 0,
        );
        expect(result, 60.0);
      });

      test('returns null when totalCarbs <= 0', () {
        final result = CalculationService.calculateTotalBolus(
          settings: settings,
          totalCarbs: 0,
          mealType: MealType.almuerzo,
        );
        expect(result, isNull);
      });

      test('returns null when totalCarbs is negative', () {
        final result = CalculationService.calculateTotalBolus(
          settings: settings,
          totalCarbs: -10,
          mealType: MealType.almuerzo,
        );
        expect(result, isNull);
      });
    });
  });

  group('calculateBolus', () {
    const settings = InsulinSettings(
      ratioBase: 1.0,
      ratioDesayuno: 1.5,
      factorCorreccion: 50,
      glucosaObjetivo: 100,
    );

    test('parts are exact and only the total is rounded', () {
      // meal = 13g/10 * 1.0 = 1.3; correction = (165-100)/50 = 1.3
      final b = CalculationService.calculateBolus(
        settings: settings,
        totalCarbs: 13,
        mealType: null,
        glucose: 165,
      )!;
      expect(b.meal, closeTo(1.3, 1e-9));
      expect(b.correction, closeTo(1.3, 1e-9));
      expect(b.total, 2.5); // round(2.6) to half units
      expect(BolusBreakdown.formatPart(b.meal), '1.3');
    });

    test('correction is null without glucose', () {
      final b = CalculationService.calculateBolus(
        settings: settings,
        totalCarbs: 40,
        mealType: null,
      )!;
      expect(b.correction, isNull);
      expect(b.total, 4.0);
    });

    test('uses the meal-specific ratio', () {
      final b = CalculationService.calculateBolus(
        settings: settings,
        totalCarbs: 40,
        mealType: MealType.desayuno,
      )!;
      expect(b.total, 6.0);
    });

    test('matches calculateTotalBolus', () {
      expect(
        CalculationService.calculateTotalBolus(
          settings: settings,
          totalCarbs: 13,
          mealType: null,
          glucose: 165,
        ),
        2.5,
      );
    });
  });

  group('InsulinSettings checks', () {
    test('hasMealSpecificRatios', () {
      const base = InsulinSettings(
          ratioBase: 1, factorCorreccion: 50, glucosaObjetivo: 100);
      expect(base.hasMealSpecificRatios, isFalse);
      expect(base.copyWith(ratioCena: 1).hasMealSpecificRatios, isFalse);
      expect(base.copyWith(ratioCena: 1.2).hasMealSpecificRatios, isTrue);
    });

    test('flags mg/dL values left over after switching to mmol/L', () {
      const legacy = InsulinSettings(
        ratioBase: 1,
        factorCorreccion: 50,
        glucosaObjetivo: 100,
        usesMmolL: true,
      );
      expect(legacy.hasImplausibleGlucoseSettings, isTrue);
    });

    test('accepts normal values in both units', () {
      const mgdl = InsulinSettings(
          ratioBase: 1, factorCorreccion: 50, glucosaObjetivo: 100);
      const mmol = InsulinSettings(
        ratioBase: 1,
        factorCorreccion: 2.8,
        glucosaObjetivo: 5.5,
        usesMmolL: true,
      );
      const lowEdge = InsulinSettings(
        ratioBase: 1,
        factorCorreccion: 0.3,
        glucosaObjetivo: 3.3,
        usesMmolL: true,
      );
      expect(mgdl.hasImplausibleGlucoseSettings, isFalse);
      expect(mmol.hasImplausibleGlucoseSettings, isFalse);
      expect(lowEdge.hasImplausibleGlucoseSettings, isFalse);
    });
  });
}
