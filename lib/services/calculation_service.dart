import 'dart:math' as math;

import '../models/insulin_settings.dart';
import '../models/meal_type.dart';

/// Pure calculation functions for carbohydrate counting and insulin dosing.
/// ALL formulas here are medical logic and must not be changed.
///
/// Extracted from calculator_page.dart and insulin_settings.dart
/// to centralize calculation logic in one place.
class CalculationService {
  CalculationService._();

  // ── Food macro calculations ──────────────────────────────────────

  /// Calculate total carbs from grams of a food.
  /// Formula: carbs = (carbsPer100g / 100) × grams
  static double carbsFromGrams(double carbsPer100g, double grams) {
    return (carbsPer100g / 100) * grams;
  }

  /// Calculate rations from total carbs.
  /// Formula: rations = carbs / 10
  static double rationsFromCarbs(double carbs) {
    return carbs / 10;
  }

  /// Calculate carbs from rations.
  /// Formula: carbs = rations × 10
  static double carbsFromRations(double rations) {
    return rations * 10;
  }

  /// Calculate grams needed to reach a target carb amount.
  /// Formula: grams = (targetCarbs × 100) / carbsPer100g
  static double gramsFromCarbs(double targetCarbs, double carbsPer100g) {
    if (carbsPer100g <= 0) return 0;
    return (targetCarbs * 100) / carbsPer100g;
  }

  /// Calculate total macro (fat/protein) from grams of a food.
  /// Formula: total = (per100g / 100) × grams
  static double macroFromGrams(double per100g, double grams) {
    return (per100g / 100) * grams;
  }

  // ── Bolus calculations (delegates to InsulinSettings) ────────────

  /// Single source of truth for the insulin bolus shown and saved.
  ///
  /// [glucose] is in the user's display unit (same unit as the settings'
  /// target and correction factor). [activeInsulin] is the insulin on board
  /// in units; when [InsulinSettings.iobEnabled] it is subtracted from the
  /// correction only (never from the meal bolus, never below 0).
  /// Returns null when there are no carbs.
  static BolusBreakdown? calculateBolus({
    required InsulinSettings settings,
    required double totalCarbs,
    required MealType? mealType,
    double? glucose,
    double activeInsulin = 0,
  }) {
    if (totalCarbs <= 0) return null;

    final mealBolus = settings.calculateMealBolus(
      totalCarbs,
      mealType: mealType,
    );
    final hasGlucose = glucose != null && glucose > 0;
    final rawCorrection = hasGlucose ? settings.calculateCorrection(glucose) : null;

    final iob = settings.iobEnabled && activeInsulin > 0 ? activeInsulin : 0.0;
    final iobApplied =
        rawCorrection != null ? math.min(iob, rawCorrection) : 0.0;
    final correction =
        rawCorrection != null ? rawCorrection - iobApplied : null;

    return BolusBreakdown(
      meal: mealBolus,
      correction: correction,
      total: settings.roundBolus(mealBolus + (correction ?? 0)),
      activeInsulin: iob,
      iobApplied: iobApplied,
      isHypo: hasGlucose && settings.isHypo(glucose),
    );
  }

  /// Calculate total insulin bolus = meal bolus + correction, then rounded.
  /// Returns null if there are no carbs.
  static double? calculateTotalBolus({
    required InsulinSettings settings,
    required double totalCarbs,
    required MealType? mealType,
    double glucose = 0,
  }) {
    return calculateBolus(
      settings: settings,
      totalCarbs: totalCarbs,
      mealType: mealType,
      glucose: glucose,
    )?.total;
  }
}

/// Result of [CalculationService.calculateBolus].
///
/// [meal] and [correction] are the exact (unrounded) parts; only [total] is
/// rounded to the pen's increment. Rounding the parts separately made the
/// breakdown not add up (1.3 + 1.3 shown as 1.5 + 1.5 = 2.5).
class BolusBreakdown {
  final double meal;

  /// Correction after subtracting insulin on board. Null when no glucose
  /// was entered.
  final double? correction;

  /// Rounded dose to inject.
  final double total;

  /// Insulin on board considered (0 when IOB is disabled).
  final double activeInsulin;

  /// Part of [activeInsulin] actually subtracted from the correction.
  final double iobApplied;

  /// Entered glucose is below the hypoglycaemia threshold.
  final bool isHypo;

  const BolusBreakdown({
    required this.meal,
    required this.correction,
    required this.total,
    this.activeInsulin = 0,
    this.iobApplied = 0,
    this.isHypo = false,
  });

  /// Formats an exact (unrounded) part of the breakdown.
  static String formatPart(double units) => units.toStringAsFixed(1);
}
