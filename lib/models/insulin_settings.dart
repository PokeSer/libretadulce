import '../models/meal_type.dart';
import '../services/insulin_on_board.dart';

class InsulinSettings {
  final double ratioBase;
  final double? ratioDesayuno;
  final double? ratioMediaManana;
  final double? ratioAlmuerzo;
  final double? ratioMerienda;
  final double? ratioCena;
  final double? ratioSnack;
  final double factorCorreccion;
  final double glucosaObjetivo;
  final bool supportsHalfUnits;
  final bool roundBolusDown;
  final bool usesMmolL;

  /// Subtract insulin on board (from boluses logged in the app) from the
  /// correction.
  final bool iobEnabled;

  /// Duration of insulin action, in hours, used for insulin on board.
  final double insulinDurationHours;

  /// Below this glucose the calculator shows a hypoglycaemia warning.
  /// Always stored in **mg/dL**, whatever the display unit, so switching
  /// units never changes its meaning.
  final double hypoThresholdMgdl;

  static const double defaultHypoThresholdMgdl = 70;
  static const double minHypoThresholdMgdl = 50;
  static const double maxHypoThresholdMgdl = 100;

  /// mg/dL per mmol/L. Single source of truth for glucose unit conversion.
  static const double mmolConversionFactor = 18.018;

  /// Plausible range for the glucose target, in mg/dL. Values outside it are
  /// almost certainly a typo or a value entered in the wrong unit.
  static const double minTargetMgdl = 60;
  static const double maxTargetMgdl = 250;

  /// Plausible range for the correction factor (ISF), in mg/dL per unit.
  static const double minFactorMgdl = 5;
  static const double maxFactorMgdl = 400;

  /// Converts a glucose-denominated value (target or correction factor)
  /// between units when the user flips the mg/dL ↔ mmol/L switch.
  /// Both target and ISF scale by the same factor.
  static double convertGlucoseUnit(double value, {required bool toMmol}) =>
      toMmol ? value / mmolConversionFactor : value * mmolConversionFactor;

  const InsulinSettings({
    required this.ratioBase,
    this.ratioDesayuno,
    this.ratioMediaManana,
    this.ratioAlmuerzo,
    this.ratioMerienda,
    this.ratioCena,
    this.ratioSnack,
    required this.factorCorreccion,
    required this.glucosaObjetivo,
    this.supportsHalfUnits = true,
    this.roundBolusDown = false,
    this.usesMmolL = false,
    this.iobEnabled = true,
    this.insulinDurationHours = InsulinOnBoard.defaultDurationHours,
    this.hypoThresholdMgdl = defaultHypoThresholdMgdl,
  });

  /// True when [glucose] (in the display unit) is below the hypo threshold.
  bool isHypo(double glucose) => toMgdl(glucose) < hypoThresholdMgdl;

  double getMealRatio(MealType? mealType) {
    switch (mealType) {
      case MealType.desayuno:
        return ratioDesayuno ?? ratioBase;
      case MealType.mediaManana:
        return ratioMediaManana ?? ratioBase;
      case MealType.almuerzo:
        return ratioAlmuerzo ?? ratioBase;
      case MealType.merienda:
        return ratioMerienda ?? ratioBase;
      case MealType.cena:
        return ratioCena ?? ratioBase;
      case MealType.snack:
        return ratioSnack ?? ratioBase;
      default:
        return ratioBase;
    }
  }

  /// True when at least one meal-specific ratio overrides [ratioBase], so
  /// the bolus depends on the selected meal type.
  bool get hasMealSpecificRatios => [
        ratioDesayuno,
        ratioMediaManana,
        ratioAlmuerzo,
        ratioMerienda,
        ratioCena,
        ratioSnack,
      ].any((r) => r != null && r != ratioBase);

  /// True when the target or correction factor, read in the current unit,
  /// is outside the plausible range. Typical cause: values saved in mg/dL
  /// before switching to mmol/L (target "100" read as 100 mmol/L), which
  /// silently disables correction.
  bool get hasImplausibleGlucoseSettings {
    final target = toMgdl(glucosaObjetivo);
    final factor = toMgdl(factorCorreccion);
    // Small tolerance so values rounded for display (e.g. 3.3 mmol/L) pass.
    const tol = 0.02;
    return target < minTargetMgdl * (1 - tol) ||
        target > maxTargetMgdl * (1 + tol) ||
        factor < minFactorMgdl * (1 - tol) ||
        factor > maxFactorMgdl * (1 + tol);
  }

  double calculateMealBolus(double carbs, {MealType? mealType}) {
    final raciones = carbs / 10;
    return raciones * getMealRatio(mealType);
  }

  double calculateCorrection(double glucosaActual) {
    if (glucosaActual <= glucosaObjetivo) return 0;
    return (glucosaActual - glucosaObjetivo) / factorCorreccion;
  }

  /// Converts a glucose [value] expressed in mg/dL to the user's display unit
  /// (mg/dL → mmol/L when [usesMmolL] is true; identity otherwise).
  double toMmol(double value) => usesMmolL ? value / mmolConversionFactor : value;

  /// Converts a glucose [value] expressed in the user's display unit to mg/dL
  /// (mmol/L → mg/dL when [usesMmolL] is true; identity otherwise).
  double toMgdl(double value) => usesMmolL ? value * mmolConversionFactor : value;

  /// Converts a glucose value entered by the user (in their display unit) into
  /// the canonical unit persisted in Firestore, which is **always mg/dL**.
  ///
  /// This is the inverse of [fromStoredGlucoseUnit].
  double toStoredGlucoseUnit(double displayValue) => toMgdl(displayValue);

  /// Converts a glucose value read from Firestore (canonical **mg/dL**) back
  /// into the user's display unit for presentation and editing.
  ///
  /// This is the inverse of [toStoredGlucoseUnit].
  double fromStoredGlucoseUnit(double storedMgdl) => toMmol(storedMgdl);

  String glucoseLabel() => usesMmolL ? 'mmol/L' : 'mg/dL';

  String formatGlucose(double value) {
    return usesMmolL ? value.toStringAsFixed(1) : value.toStringAsFixed(0);
  }

  double roundBolus(double units) {
    if (roundBolusDown) {
      if (supportsHalfUnits) {
        return (units * 2).floorToDouble() / 2;
      }
      return units.floorToDouble();
    }
    if (supportsHalfUnits) {
      return (units * 2).roundToDouble() / 2;
    }
    return units.roundToDouble();
  }

  String formatBolus(double units) {
    final rounded = roundBolus(units);
    return rounded.toStringAsFixed(supportsHalfUnits ? 1 : 0);
  }

  factory InsulinSettings.fromFirestore(Map<String, dynamic> data) {
    return InsulinSettings(
      ratioBase: (data['ratioBase'] as num?)?.toDouble() ?? 10.0,
      ratioDesayuno: (data['ratioDesayuno'] as num?)?.toDouble(),
      ratioMediaManana: (data['ratioMediaManana'] as num?)?.toDouble(),
      ratioAlmuerzo: (data['ratioAlmuerzo'] as num?)?.toDouble(),
      ratioMerienda: (data['ratioMerienda'] as num?)?.toDouble(),
      ratioCena: (data['ratioCena'] as num?)?.toDouble(),
      ratioSnack: (data['ratioSnack'] as num?)?.toDouble(),
      factorCorreccion: (data['factorCorreccion'] as num?)?.toDouble() ?? 50.0,
      glucosaObjetivo: (data['glucosaObjetivo'] as num?)?.toDouble() ?? 100.0,
      supportsHalfUnits: data['supportsHalfUnits'] ?? true,
      roundBolusDown: data['roundBolusDown'] ?? false,
      usesMmolL: data['usesMmolL'] ?? false,
      iobEnabled: data['iobEnabled'] ?? true,
      insulinDurationHours:
          ((data['insulinDurationHours'] as num?)?.toDouble() ??
                  InsulinOnBoard.defaultDurationHours)
              .clamp(InsulinOnBoard.minDurationHours,
                  InsulinOnBoard.maxDurationHours),
      hypoThresholdMgdl: ((data['hypoThresholdMgdl'] as num?)?.toDouble() ??
              defaultHypoThresholdMgdl)
          .clamp(minHypoThresholdMgdl, maxHypoThresholdMgdl),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'ratioBase': ratioBase,
      if (ratioDesayuno != null) 'ratioDesayuno': ratioDesayuno,
      if (ratioMediaManana != null) 'ratioMediaManana': ratioMediaManana,
      if (ratioAlmuerzo != null) 'ratioAlmuerzo': ratioAlmuerzo,
      if (ratioMerienda != null) 'ratioMerienda': ratioMerienda,
      if (ratioCena != null) 'ratioCena': ratioCena,
      if (ratioSnack != null) 'ratioSnack': ratioSnack,
      'factorCorreccion': factorCorreccion,
      'glucosaObjetivo': glucosaObjetivo,
      'supportsHalfUnits': supportsHalfUnits,
      'roundBolusDown': roundBolusDown,
      'usesMmolL': usesMmolL,
      'iobEnabled': iobEnabled,
      'insulinDurationHours': insulinDurationHours,
      'hypoThresholdMgdl': hypoThresholdMgdl,
    };
  }

  InsulinSettings copyWith({
    double? ratioBase,
    double? ratioDesayuno,
    bool clearRatioDesayuno = false,
    double? ratioMediaManana,
    bool clearRatioMediaManana = false,
    double? ratioAlmuerzo,
    bool clearRatioAlmuerzo = false,
    double? ratioMerienda,
    bool clearRatioMerienda = false,
    double? ratioCena,
    bool clearRatioCena = false,
    double? ratioSnack,
    bool clearRatioSnack = false,
    double? factorCorreccion,
    double? glucosaObjetivo,
    bool? supportsHalfUnits,
    bool? roundBolusDown,
    bool? usesMmolL,
    bool? iobEnabled,
    double? insulinDurationHours,
    double? hypoThresholdMgdl,
  }) {
    return InsulinSettings(
      ratioBase: ratioBase ?? this.ratioBase,
      ratioDesayuno:
          clearRatioDesayuno ? null : (ratioDesayuno ?? this.ratioDesayuno),
      ratioMediaManana: clearRatioMediaManana
          ? null
          : (ratioMediaManana ?? this.ratioMediaManana),
      ratioAlmuerzo:
          clearRatioAlmuerzo ? null : (ratioAlmuerzo ?? this.ratioAlmuerzo),
      ratioMerienda:
          clearRatioMerienda ? null : (ratioMerienda ?? this.ratioMerienda),
      ratioCena: clearRatioCena ? null : (ratioCena ?? this.ratioCena),
      ratioSnack: clearRatioSnack ? null : (ratioSnack ?? this.ratioSnack),
      factorCorreccion: factorCorreccion ?? this.factorCorreccion,
      glucosaObjetivo: glucosaObjetivo ?? this.glucosaObjetivo,
      supportsHalfUnits: supportsHalfUnits ?? this.supportsHalfUnits,
      roundBolusDown: roundBolusDown ?? this.roundBolusDown,
      usesMmolL: usesMmolL ?? this.usesMmolL,
      iobEnabled: iobEnabled ?? this.iobEnabled,
      insulinDurationHours: insulinDurationHours ?? this.insulinDurationHours,
      hypoThresholdMgdl: hypoThresholdMgdl ?? this.hypoThresholdMgdl,
    );
  }
}
