import 'package:flutter_test/flutter_test.dart';
import 'package:libretadulce/models/insulin_settings.dart';
import 'package:libretadulce/services/calculation_service.dart';
import 'package:libretadulce/services/insulin_on_board.dart';

void main() {
  group('InsulinOnBoard.fractionRemaining', () {
    double f(int minutes, [double hours = 4]) =>
        InsulinOnBoard.fractionRemaining(Duration(minutes: minutes),
            durationHours: hours);

    test('starts at 1 and ends at 0', () {
      expect(f(0), 1.0);
      expect(f(240), 0.0);
      expect(f(500), 0.0);
    });

    test('decreases monotonically', () {
      var prev = 1.0;
      for (var m = 5; m <= 240; m += 5) {
        final v = f(m);
        expect(v, lessThanOrEqualTo(prev + 1e-12), reason: 'at $m min');
        prev = v;
      }
    });

    test('decays linearly over the duration', () {
      expect(f(60), closeTo(0.75, 1e-9));
      expect(f(120), closeTo(0.5, 1e-9));
      expect(f(180), closeTo(0.25, 1e-9));
    });

    test('longer duration keeps insulin active longer', () {
      expect(f(180, 5), greaterThan(f(180, 4)));
      expect(f(180, 3), 0.0);
    });
  });

  group('InsulinOnBoard.calculate', () {
    final at = DateTime(2026, 11, 30, 14, 0);

    test('sums active doses and ignores old, future and empty ones', () {
      final doses = [
        InsulinDose(time: at.subtract(const Duration(hours: 5)), units: 6),
        InsulinDose(time: at.subtract(const Duration(hours: 2)), units: 4),
        InsulinDose(time: at.add(const Duration(minutes: 10)), units: 3),
        InsulinDose(time: at.subtract(const Duration(hours: 1)), units: 0),
      ];
      final iob =
          InsulinOnBoard.calculate(doses, at: at, durationHours: 4);
      final expected = 4 *
          InsulinOnBoard.fractionRemaining(const Duration(hours: 2),
              durationHours: 4);
      expect(iob, closeTo(expected, 1e-9));
    });
  });

  group('calculateBolus with insulin on board', () {
    const settings = InsulinSettings(
      ratioBase: 1.0,
      factorCorreccion: 50,
      glucosaObjetivo: 100,
    );

    test('IOB reduces only the correction', () {
      // meal 4.0, correction (200-100)/50 = 2.0, IOB 1.2 -> correction 0.8
      final b = CalculationService.calculateBolus(
        settings: settings,
        totalCarbs: 40,
        mealType: null,
        glucose: 200,
        activeInsulin: 1.2,
      )!;
      expect(b.meal, 4.0);
      expect(b.correction, closeTo(0.8, 1e-9));
      expect(b.iobApplied, closeTo(1.2, 1e-9));
      expect(b.total, 5.0);
    });

    test('IOB larger than correction never reduces the meal bolus', () {
      final b = CalculationService.calculateBolus(
        settings: settings,
        totalCarbs: 40,
        mealType: null,
        glucose: 150,
        activeInsulin: 3,
      )!;
      expect(b.correction, 0);
      expect(b.iobApplied, closeTo(1.0, 1e-9));
      expect(b.activeInsulin, 3);
      expect(b.total, 4.0);
    });

    test('IOB is ignored without glucose', () {
      final b = CalculationService.calculateBolus(
        settings: settings,
        totalCarbs: 40,
        mealType: null,
        activeInsulin: 3,
      )!;
      expect(b.correction, isNull);
      expect(b.iobApplied, 0);
      expect(b.total, 4.0);
    });

    test('IOB is ignored when disabled', () {
      final b = CalculationService.calculateBolus(
        settings: settings.copyWith(iobEnabled: false),
        totalCarbs: 40,
        mealType: null,
        glucose: 200,
        activeInsulin: 1.2,
      )!;
      expect(b.correction, 2.0);
      expect(b.activeInsulin, 0);
      expect(b.total, 6.0);
    });
  });

  group('hypoglycaemia flag', () {
    test('mg/dL below threshold', () {
      const s = InsulinSettings(
          ratioBase: 1, factorCorreccion: 50, glucosaObjetivo: 100);
      final low = CalculationService.calculateBolus(
          settings: s, totalCarbs: 20, mealType: null, glucose: 65)!;
      final ok = CalculationService.calculateBolus(
          settings: s, totalCarbs: 20, mealType: null, glucose: 70)!;
      expect(low.isHypo, isTrue);
      expect(ok.isHypo, isFalse);
    });

    test('threshold is stored in mg/dL and works in mmol/L', () {
      const s = InsulinSettings(
        ratioBase: 1,
        factorCorreccion: 2.8,
        glucosaObjetivo: 5.5,
        usesMmolL: true,
      );
      expect(s.isHypo(3.5), isTrue); // ~63 mg/dL
      expect(s.isHypo(4.2), isFalse); // ~76 mg/dL
    });
  });

  group('InsulinSettings persistence of new fields', () {
    test('defaults for documents saved by older versions', () {
      final s = InsulinSettings.fromFirestore({
        'ratioBase': 1.0,
        'factorCorreccion': 50.0,
        'glucosaObjetivo': 100.0,
      });
      expect(s.iobEnabled, isTrue);
      expect(s.insulinDurationHours, 4);
      expect(s.hypoThresholdMgdl, 70);
    });

    test('round-trips and clamps out-of-range values', () {
      const original = InsulinSettings(
        ratioBase: 1,
        factorCorreccion: 50,
        glucosaObjetivo: 100,
        iobEnabled: false,
        insulinDurationHours: 5,
        hypoThresholdMgdl: 80,
      );
      final restored =
          InsulinSettings.fromFirestore(original.toFirestore());
      expect(restored.iobEnabled, isFalse);
      expect(restored.insulinDurationHours, 5);
      expect(restored.hypoThresholdMgdl, 80);

      final clamped = InsulinSettings.fromFirestore({
        ...original.toFirestore(),
        'insulinDurationHours': 1,
        'hypoThresholdMgdl': 300,
      });
      expect(clamped.insulinDurationHours, 3);
      expect(clamped.hypoThresholdMgdl, 100);
    });
  });
}
