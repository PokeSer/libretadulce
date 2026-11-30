/// A rapid-acting insulin dose recorded at [time].
class InsulinDose {
  final DateTime time;
  final double units;

  const InsulinDose({required this.time, required this.units});
}

/// Insulin on board (IOB): how much of previous boluses is still active.
///
/// Uses a **linear decay** over the duration of insulin action: a dose is
/// 100% active when given and 0% after [durationHours]. This is deliberately
/// conservative. IOB is only used to *reduce* a correction, so overestimating
/// it is the safe side (less insulin, less risk of hypoglycaemia from
/// stacking). Physiological exponential curves (OpenAPS/Loop) report less
/// IOB from ~1 h on — e.g. 0.34 vs 0.50 at 2 h for a 4 h duration — and would
/// allow larger corrections.
class InsulinOnBoard {
  InsulinOnBoard._();

  /// Allowed duration of insulin action.
  static const double minDurationHours = 3;
  static const double maxDurationHours = 8;
  static const double defaultDurationHours = 4;

  /// Fraction (0..1) of a dose still active [elapsed] after it was given.
  static double fractionRemaining(
    Duration elapsed, {
    required double durationHours,
  }) {
    final t = elapsed.inSeconds / 60.0;
    if (t <= 0) return 1;
    final td = durationHours.clamp(minDurationHours, maxDurationHours) * 60;
    if (t >= td) return 0;
    return 1 - t / td;
  }

  /// Total units still active at [at] from [doses].
  ///
  /// Doses at or after [at] are ignored (a meal logged in the past must not
  /// count insulin injected later), as are non-positive doses.
  static double calculate(
    Iterable<InsulinDose> doses, {
    required DateTime at,
    required double durationHours,
  }) {
    double total = 0;
    for (final dose in doses) {
      if (dose.units <= 0 || !dose.time.isBefore(at)) continue;
      total += dose.units *
          fractionRemaining(at.difference(dose.time),
              durationHours: durationHours);
    }
    return total;
  }
}
