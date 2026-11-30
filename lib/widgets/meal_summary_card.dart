import 'package:flutter/material.dart';
import '../core/extensions/context_extensions.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimens.dart';
import '../l10n/app_localizations.dart';
import '../models/insulin_settings.dart';
import '../services/calculation_service.dart';
import 'bolus_result_card.dart';
import 'glucose_input_field.dart';

/// Card displaying total carbs, total rations, optional bolus result,
/// and glucose input for the current meal plate.
class MealSummaryCard extends StatelessWidget {
  final double totalCarbs;
  final double totalRations;
  final double totalFats;
  final double totalProteins;
  /// Bolus computed by [CalculationService.calculateBolus]; null when there
  /// are no carbs yet.
  final BolusBreakdown? bolus;

  /// True when no meal type is selected yet. If the settings have
  /// meal-specific ratios, the bolus is withheld until a type is chosen so
  /// the dose shown is the same one that gets saved.
  final bool mealTypeMissing;
  final TextEditingController glucoseController;
  final ValueChanged<String>? onGlucoseChanged;
  final InsulinSettings? insulinSettings;
  final bool settingsLoaded;
  final VoidCallback? onConfigureTap;

  const MealSummaryCard({
    super.key,
    required this.totalCarbs,
    required this.totalRations,
    this.totalFats = 0,
    this.totalProteins = 0,
    this.bolus,
    this.mealTypeMissing = false,
    required this.glucoseController,
    this.onGlucoseChanged,
    this.insulinSettings,
    this.settingsLoaded = false,
    this.onConfigureTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = context.isDarkMode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── Totals card ──
        Container(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
          decoration: BoxDecoration(
            color: isDark
                ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)
                : Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(AppDimens.radiusCard),
            border: Border.all(
              color: isDark
                  ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.4)
                  : Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row 1: icon + title + rations
              Row(
                children: [
                  Icon(Icons.summarize, color: Theme.of(context).colorScheme.primary, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.calcTotalPlate,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 16,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.calcTotalRac(totalRations.toStringAsFixed(1)),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Row 2: macro pills
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  _macroPill(
                    l10n.calcTotalHC(totalCarbs.toStringAsFixed(1)),
                    Theme.of(context).colorScheme.primary,
                    isDark,
                  ),
                  if (totalFats > 0)
                    _macroPill(
                      l10n.calcTotalFats(totalFats.toStringAsFixed(1)),
                      Theme.of(context).colorScheme.tertiary,
                      isDark,
                    ),
                  if (totalProteins > 0)
                    _macroPill(
                      l10n.calcTotalProteins(totalProteins.toStringAsFixed(1)),
                      Theme.of(context).colorScheme.secondary,
                      isDark,
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // ── Bolus section (only when settings loaded) ──
        if (settingsLoaded && insulinSettings != null) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(AppDimens.radiusDialog),
              border: Border.all(
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(Icons.water_drop, color: Theme.of(context).colorScheme.primary, size: 20),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.calcBolusTitle,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GlucoseInputField(
                  controller: glucoseController,
                  settings: insulinSettings!,
                  l10n: l10n,
                  onChanged: onGlucoseChanged,
                ),
                const SizedBox(height: 16),
                _buildBolusResult(context, l10n, insulinSettings!),
              ],
            ),
          ),
        ],
        if (settingsLoaded && insulinSettings == null)
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimens.radiusCard),
            ),
            color: Theme.of(context).cardColor,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ExcludeSemantics(
                    child: Icon(Icons.water_drop,
                        color: AppColors.textMuted(context), size: 28),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.calcConfigureMessage,
                      style: TextStyle(
                        color: AppColors.textSecondary(context),
                        fontSize: 13,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: onConfigureTap,
                    child: Text(l10n.calcConfigureButton),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildBolusResult(
    BuildContext context,
    AppLocalizations l10n,
    InsulinSettings settings,
  ) {
    if (settings.hasImplausibleGlucoseSettings) {
      return _notice(
        context,
        icon: Icons.warning_amber_rounded,
        color: AppColors.error(context),
        text: l10n.calcSettingsImplausible,
        action: TextButton(
          onPressed: onConfigureTap,
          child: Text(l10n.calcConfigureButton),
        ),
      );
    }

    if (mealTypeMissing && settings.hasMealSpecificRatios) {
      return _notice(
        context,
        icon: Icons.restaurant_menu,
        color: Theme.of(context).colorScheme.primary,
        text: l10n.calcChooseMealTypeForBolus,
      );
    }

    final b = bolus;
    if (b == null) {
      return Text(
        l10n.calcCalculating,
        style: TextStyle(
          color: AppColors.textMuted(context),
          fontSize: 13,
        ),
      );
    }

    // Parts are exact (1 decimal); only the total is rounded to the pen.
    final mealText = BolusBreakdown.formatPart(b.meal);
    final correctionText =
        b.correction != null ? BolusBreakdown.formatPart(b.correction!) : '--';
    final totalText = settings.formatBolus(b.total);
    final unitSuffix = l10n.calcBolusUnitSuffix;

    final card = BolusResultCard(
      mealBolusLabel: l10n.calcBolusMeal,
      mealBolusValue: mealText,
      correctionLabel: l10n.calcBolusCorrection,
      correctionValue: correctionText,
      totalLabel: l10n.calcBolusTotal,
      totalValue: totalText,
      unitSuffix: unitSuffix,
      semanticsLabel:
          '${l10n.calcBolusMeal}: $mealText $unitSuffix, '
          '${l10n.calcBolusCorrection}: $correctionText $unitSuffix, '
          '${l10n.calcBolusTotal}: $totalText $unitSuffix',
    );

    final showIob = b.activeInsulin >= 0.05;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (b.isHypo) ...[
          _notice(
            context,
            icon: Icons.warning_amber_rounded,
            color: AppColors.error(context),
            text: l10n.calcHypoWarning(
              '${glucoseController.text.trim()} ${settings.glucoseLabel()}',
            ),
          ),
          const SizedBox(height: 12),
        ],
        card,
        if (showIob) ...[
          const SizedBox(height: 8),
          Text(
            l10n.calcIobLine(
              BolusBreakdown.formatPart(b.activeInsulin),
              BolusBreakdown.formatPart(b.iobApplied),
            ),
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary(context),
            ),
          ),
        ],
      ],
    );
  }

  Widget _notice(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String text,
    Widget? action,
  }) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppDimens.radiusCard),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            ExcludeSemantics(child: Icon(icon, color: color, size: 22)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: const TextStyle(fontSize: 13)),
            ),
            ?action,
          ],
        ),
      ),
    );
  }

  static Widget _macroPill(String text, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: color,
        ),
      ),
    );
  }
}
