import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimens.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/formatters.dart';
import '../models/food.dart';
import '../models/meal_type.dart';
import '../services/food_repository.dart';
import '../services/meal_history_service.dart';
import '../services/insulin_settings_service.dart';
import '../services/meal_template_service.dart';
import '../models/insulin_settings.dart';
import '../models/meal_template.dart';
import '../services/calculation_service.dart';
import '../services/insulin_on_board.dart';
import '../widgets/calculator_action_bar.dart';
import '../widgets/calculator_empty_plate_buttons.dart';
import '../widgets/calculator_favorites_row.dart';
import '../widgets/calculator_plate_header.dart';
import '../widgets/calculator_result_display.dart';
import '../widgets/calculator_selected_food_info.dart';
import '../widgets/confirm_delete_dialog.dart';
import '../widgets/date_time_picker_tile.dart';
import '../widgets/food_item_row.dart';
import '../widgets/food_photo_analyzer_sheet.dart';
import '../widgets/food_search_sheet.dart';
import '../widgets/meal_summary_card.dart';
import '../widgets/meal_type_chip_selector.dart';
import 'insulin_settings_page.dart';
import '../l10n/app_localizations.dart';
import '../core/utils/meal_type_localizer.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage>
    with TickerProviderStateMixin {
  final User? user = FirebaseAuth.instance.currentUser;

  late final TabController _tabController;
  bool _isInverseMode = false;

  String? _selectedFoodName;
  double _selectedCarbsPer100g = 0.0;
  double _selectedFatsPer100g = 0.0;
  double _selectedProteinsPer100g = 0.0;
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _inputFocusNode = FocusNode();

  double _calculatedGrams = 0.0;
  double _totalCarbs = 0.0;
  double _totalRaciones = 0.0;
  double _totalFats = 0.0;
  double _totalProteins = 0.0;

  final List<_PlateItem> _mealItems = [];
  int _mealItemCounter = 0;
  MealType? _selectedMealType;
  /// Time picked by the user; null means "now". Previously the time was
  /// fixed when the page was created, so with the app left open meals were
  /// saved hours late and insulin on board was computed at the wrong time.
  DateTime? _customTime;
  DateTime get _selectedTime => _customTime ?? DateTime.now();

  final TextEditingController _glucosaController = TextEditingController();
  InsulinSettings? _insulinSettings;
  bool _settingsLoaded = false;

  /// Boluses logged in the last hours, for insulin on board.
  List<InsulinDose> _recentDoses = const [];
  StreamSubscription<List<MealEntry>>? _recentDosesSub;

  void _watchRecentDoses() {
    if (user == null) return;
    final now = DateTime.now();
    // Window covers the longest allowed insulin duration; entries are kept
    // live so a meal saved now immediately counts as insulin on board.
    _recentDosesSub = MealHistoryService.watchRange(
      user!.uid,
      now.subtract(
          Duration(minutes: (InsulinOnBoard.maxDurationHours * 60).round())),
      now.add(const Duration(days: 1)),
    ).listen((entries) {
      if (!mounted) return;
      setState(() {
        _recentDoses = [
          for (final e in entries)
            if (e.totalBolus != null && e.totalBolus! > 0)
              InsulinDose(time: e.timestamp, units: e.totalBolus!),
        ];
      });
    }, onError: (Object e) {
      debugPrint('[CalculatorPage._watchRecentDoses] Error: $e');
    });
  }

  /// Insulin on board at the meal's time (the time picker), so a meal logged
  /// in the past only counts insulin given before it.
  double get _activeInsulin {
    final settings = _insulinSettings;
    if (settings == null || !settings.iobEnabled) return 0;
    return InsulinOnBoard.calculate(
      _recentDoses,
      at: _selectedTime,
      durationHours: settings.insulinDurationHours,
    );
  }

  static const _prefsLastMealTypeKey = 'last_meal_type';
  static const _prefsLastMealTypeAtKey = 'last_meal_type_at';

  /// How long a chosen meal type is remembered. Long enough to survive
  /// closing and reopening the app during the same meal, short enough that
  /// last night's "Cena" (and its ratio) is never applied to breakfast.
  static const _lastMealTypeTtl = Duration(hours: 2);

  Future<void> _loadLastMealType() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsLastMealTypeKey);
    final savedAtMs = prefs.getInt(_prefsLastMealTypeAtKey);
    // Entries without a timestamp (older app versions) are treated as stale.
    if (raw == null || savedAtMs == null) return;
    final age = DateTime.now()
        .difference(DateTime.fromMillisecondsSinceEpoch(savedAtMs));
    if (age.isNegative || age > _lastMealTypeTtl) return;
    // Don't override a type the user picked while prefs were loading.
    if (mounted && _selectedMealType == null) {
      setState(() => _selectedMealType = MealType.fromString(raw));
    }
  }

  Future<void> _saveLastMealType(MealType type) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsLastMealTypeKey, type.rawValue);
    await prefs.setInt(
      _prefsLastMealTypeAtKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  void _calculateMacros() {
    if (_inputController.text.isEmpty) {
      setState(() {
        _calculatedGrams = 0.0;
        _totalCarbs = 0.0;
        _totalRaciones = 0.0;
        _totalFats = 0.0;
        _totalProteins = 0.0;
      });
      return;
    }

    final double? inputVal = parseSpanishDecimal(_inputController.text);
    if (inputVal != null) {
      setState(() {
        if (!_isInverseMode) {
          _calculatedGrams = inputVal;
          _totalCarbs = CalculationService.carbsFromGrams(
            _selectedCarbsPer100g,
            inputVal,
          );
          _totalRaciones = CalculationService.rationsFromCarbs(_totalCarbs);
          _totalFats = CalculationService.macroFromGrams(
            _selectedFatsPer100g,
            inputVal,
          );
          _totalProteins = CalculationService.macroFromGrams(
            _selectedProteinsPer100g,
            inputVal,
          );
        } else {
          // Inverse mode: only works if carbs per 100g > 0
          if (_selectedCarbsPer100g > 0) {
            _totalRaciones = inputVal;
            _totalCarbs = CalculationService.carbsFromRations(inputVal);
            _calculatedGrams = CalculationService.gramsFromCarbs(
              _totalCarbs,
              _selectedCarbsPer100g,
            );
            _totalFats = CalculationService.macroFromGrams(
              _selectedFatsPer100g,
              _calculatedGrams,
            );
            _totalProteins = CalculationService.macroFromGrams(
              _selectedProteinsPer100g,
              _calculatedGrams,
            );
          } else {
            // Can't calculate grams from raciones when carbs are 0
            _totalRaciones = 0.0;
            _totalCarbs = 0.0;
            _calculatedGrams = 0.0;
            _totalFats = 0.0;
            _totalProteins = 0.0;
          }
        }
      });
    }
  }

  bool get _canAddToMeal =>
      _selectedFoodName != null &&
      _calculatedGrams >= 0 &&
      _inputController.text.isNotEmpty;

  /// Adds a [MealItem] to the current plate, assigning it an ephemeral UI id.
  /// Must be called inside a [setState].
  void _addPlateItem(MealItem item) {
    _mealItems.add(_PlateItem(id: 'meal_${_mealItemCounter++}', item: item));
  }

  void _addToMeal() {
    if (_canAddToMeal) {
      if (!MediaQuery.of(context).disableAnimations) {
        HapticFeedback.lightImpact();
      }
      _inputFocusNode.unfocus();
      setState(() {
        _addPlateItem(
          MealItem(
            name: _selectedFoodName!,
            grams: _calculatedGrams,
            carbs: _totalCarbs,
            raciones: _totalRaciones,
            fats: _totalFats,
            proteins: _totalProteins,
          ),
        );
        _inputController.clear();
        _calculateMacros();
      });
    }
  }

  void _clearMeal() {
    final l10n = AppLocalizations.of(context);
    final savedItems = List<_PlateItem>.from(_mealItems);
    final savedMealType = _selectedMealType;
    final savedCustomTime = _customTime;
    _inputFocusNode.unfocus();
    setState(() {
      _mealItems.clear();
      _selectedMealType = null;
      _customTime = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.calcClear),
        action: SnackBarAction(
          label: l10n.calcUndo,
          onPressed: () {
            setState(() {
              _mealItems.addAll(savedItems);
              _selectedMealType = savedMealType;
              _customTime = savedCustomTime;
            });
          },
        ),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _removeMealItem(int index) {
    final l10n = AppLocalizations.of(context);
    final removedItem = _mealItems[index];
    setState(() {
      _mealItems.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.calcItemRemoved(removedItem.item.name)),
        action: SnackBarAction(
          label: l10n.calcUndo,
          onPressed: () {
            setState(() {
              _mealItems.insert(index, removedItem);
            });
          },
        ),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  double get _mealTotalRaciones =>
      _mealItems.fold(0.0, (sum, p) => sum + p.item.raciones);
  double get _mealTotalCarbs =>
      _mealItems.fold(0.0, (sum, p) => sum + p.item.carbs);
  double get _mealTotalFats =>
      _mealItems.fold(0.0, (sum, p) => sum + (p.item.fats ?? 0.0));
  double get _mealTotalProteins =>
      _mealItems.fold(0.0, (sum, p) => sum + (p.item.proteins ?? 0.0));
  // ── Repeat last meal ──────────────────────────────────────────

  Future<void> _repeatLastMeal() async {
    if (user == null) return;
    final l10n = AppLocalizations.of(context);

    // Fetch only the most recent meals (newest first) instead of the whole
    // history, then find one matching the current meal type.
    final entries = await MealHistoryService.fetchRecent(user!.uid);
    if (entries.isEmpty) return;

    final targetType = _selectedMealType;
    MealEntry? lastMeal;

    if (targetType != null) {
      // Find the most recent meal of the same type
      for (final e in entries) {
        if (e.mealType == targetType && e.items.isNotEmpty) {
          lastMeal = e;
          break;
        }
      }
    }
    // Fallback: most recent meal of any type
    lastMeal ??= entries.firstWhere(
      (e) => e.items.isNotEmpty,
      orElse: () => entries.first,
    );

    if (!mounted || lastMeal.items.isEmpty) return;

    _inputFocusNode.unfocus();
    setState(() {
      _mealItems.clear();
      for (final item in lastMeal!.items) {
        _addPlateItem(item);
      }
      _selectedMealType ??= lastMeal.mealType;
    });

    final localizedType = mealTypeLocalizedLabel(lastMeal.mealType, l10n);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.calcRepeatLastMeal(localizedType)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ── Save as template ──────────────────────────────────────────

  Future<void> _saveAsTemplate() async {
    if (_mealItems.isEmpty || user == null) return;
    final l10n = AppLocalizations.of(context);

    final nameController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.calcSaveAsTemplate),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: nameController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: l10n.calcTemplateNameHint,
              border: const OutlineInputBorder(),
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return l10n.calcTemplateNameRequired;
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(ctx, true);
              }
            },
            child: Text(l10n.calcSaveAsTemplate),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      final items = _mealItems
          .map(
            (p) => {
              'name': p.item.name,
              'grams': p.item.grams,
              'carbs': p.item.carbs,
              'raciones': p.item.raciones,
            },
          )
          .toList();

      await MealTemplateService.save(
        user!.uid,
        name: nameController.text.trim(),
        items: items,
        mealType: _selectedMealType?.rawValue,
      );

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.calcTemplateSaved)));
      }
    }
  }

  // ── Load template ─────────────────────────────────────────────

  Future<void> _loadTemplate() async {
    if (user == null) return;
    final l10n = AppLocalizations.of(context);

    final templates = await showDialog<MealTemplate>(
      context: context,
      builder: (ctx) => StreamBuilder<List<MealTemplate>>(
        stream: MealTemplateService.watchAll(user!.uid),
        builder: (context, snapshot) {
          final templates = snapshot.data ?? [];
          return AlertDialog(
            title: Text(l10n.calcLoadTemplate),
            content: SizedBox(
              width: double.maxFinite,
              child: templates.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        l10n.calcNoTemplates,
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: templates.length,
                      itemBuilder: (context, index) {
                        final t = templates[index];
                        final carbs = t.items.fold<double>(
                          0,
                          (sum, i) => sum + (i['carbs'] as num).toDouble(),
                        );
                        return ListTile(
                          title: Text(t.name),
                          subtitle: Text(
                            '${t.items.length} items · ${carbs.toStringAsFixed(0)}g HC',
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              Icons.delete_outline,
                              color: AppColors.error(context),
                            ),
                            tooltip: l10n.calcDeleteTemplate,
                            onPressed: () async {
                              final confirmed = await showConfirmDeleteDialog(
                                ctx,
                                content: l10n.calcDeleteTemplateConfirm(t.name),
                              );
                              if (confirmed == true) {
                                await MealTemplateService.delete(
                                  user!.uid,
                                  t.id,
                                );
                              }
                            },
                          ),
                          onTap: () => Navigator.pop(ctx, t),
                        );
                      },
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
              ),
            ],
          );
        },
      ),
    );

    if (templates != null && mounted) {
      _inputFocusNode.unfocus();
      setState(() {
        _mealItems.clear();
        for (final item in templates.items) {
          _addPlateItem(MealItem.fromMap(item));
        }
        if (templates.mealType != null && _selectedMealType == null) {
          _selectedMealType = MealType.fromString(templates.mealType!);
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.calcTemplateLoaded(templates.name)),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _openFoodSearchSheet() async {
    final Food? selectedFood = await showModalBottomSheet<Food>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FoodSearchSheet(),
    );
    if (selectedFood != null) {
      setState(() {
        _selectedFoodName = selectedFood.displayName;
        _selectedCarbsPer100g = selectedFood.carbsPer100g;
        _selectedFatsPer100g = selectedFood.fatsPer100g ?? 0.0;
        _selectedProteinsPer100g = selectedFood.proteinsPer100g ?? 0.0;
        _calculateMacros();
      });
    }
  }

  void _openPhotoAnalyzer() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FoodPhotoAnalyzerSheet(
        mealType: _selectedMealType,
        onAddToPlate: (result) {
          final carbs =
              CalculationService.carbsFromGrams(result.carbsPer100g, result.grams);
          final item = MealItem(
            name: result.name,
            grams: result.grams,
            carbs: carbs,
            raciones: CalculationService.rationsFromCarbs(carbs),
            fats: result.fatsPer100g != null
                ? CalculationService.macroFromGrams(
                    result.fatsPer100g!, result.grams)
                : 0.0,
            proteins: result.proteinsPer100g != null
                ? CalculationService.macroFromGrams(
                    result.proteinsPer100g!, result.grams)
                : 0.0,
          );

          if (!mounted) return;
          setState(() => _addPlateItem(item));
        },
      ),
    );
  }

  Future<void> _saveMealToHistory() async {
    if (_mealItems.isEmpty || user == null) return;
    final l10n = AppLocalizations.of(context);

    String? selectedMealType;

    if (_selectedMealType != null) {
      selectedMealType = _selectedMealType!.rawValue;
    } else {
      final mealTypes = MealType.mealList;
      await showDialog(
        context: context,
        builder: (ctx) {
          return AlertDialog(
            title: Text(l10n.calcSaveTitle),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: mealTypes.map((type) {
                return Semantics(
                  button: true,
                  label: mealTypeLocalizedLabel(type, l10n),
                  child: ListTile(
                    title: Text(mealTypeLocalizedLabel(type, l10n)),
                    onTap: () {
                      selectedMealType = type.rawValue;
                      Navigator.pop(ctx);
                    },
                  ),
                );
              }).toList(),
            ),
          );
        },
      );
    }

    if (selectedMealType != null) {
      try {
        final mealTypeEnum = MealType.fromString(selectedMealType!);
        double? totalBolus, glucoseMgdl;
        final settings = _insulinSettings;
        if (settings != null) {
          final gluc = _enteredGlucose;
          if (gluc != null && gluc > 0) {
            glucoseMgdl = settings.toStoredGlucoseUnit(gluc);
          }
          // Don't record a dose computed from settings we flag as wrong.
          if (!settings.hasImplausibleGlucoseSettings) {
            totalBolus = CalculationService.calculateBolus(
              settings: settings,
              totalCarbs: _mealTotalCarbs,
              mealType: mealTypeEnum,
              glucose: gluc,
              activeInsulin: _activeInsulin,
            )?.total;
          }
        }

        await MealHistoryService.saveEntry(
          user!.uid,
          mealType: selectedMealType!,
          totalCarbs: _mealTotalCarbs,
          totalRations: _mealTotalRaciones,
          totalFats: _mealTotalFats,
          totalProteins: _mealTotalProteins,
          items: _mealItems.map((p) => p.item.toMap()).toList(),
          totalBolus: totalBolus,
          glucose: glucoseMgdl,
          timestamp: _selectedTime,
        );

        if (mounted) {
          if (!MediaQuery.of(context).disableAnimations) HapticFeedback.mediumImpact();
          final localizedType = mealTypeLocalizedLabel(MealType.fromString(selectedMealType!), l10n);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                totalBolus != null
                    ? l10n.calcSaveSuccessBolus(
                        localizedType,
                        _insulinSettings!.formatBolus(totalBolus),
                      )
                    : l10n.calcSaveSuccess(localizedType),
              ),
            ),
          );
          _inputFocusNode.unfocus();
          _clearMeal();
        }
      } catch (e) {
        debugPrint('[CalculatorPage._saveMealToHistory] Error: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.calcSaveError(e.toString())),
              duration: const Duration(seconds: 6),
            ),
          );
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _isInverseMode = _tabController.index == 1;
          _calculateMacros();
        });
      }
    });
    _loadInsulinSettings();
    _watchRecentDoses();
    _loadLastMealType();
  }

  Future<void> _loadInsulinSettings() async {
    if (user == null) return;
    final settings = await InsulinSettingsService.getSettings(user!.uid);
    if (mounted) {
      setState(() {
        _insulinSettings = settings;
        _settingsLoaded = true;
      });
    }
  }

  /// Glucose typed by the user, in their display unit (null if empty/invalid).
  double? get _enteredGlucose {
    final text = _glucosaController.text.trim();
    if (text.isEmpty) return null;
    return parseSpanishDecimal(text);
  }

  /// Bolus for the current plate and selected meal type. The same function
  /// is used when saving, so the shown and saved doses always match.
  BolusBreakdown? _currentBolus() {
    if (_insulinSettings == null) return null;
    return CalculationService.calculateBolus(
      settings: _insulinSettings!,
      totalCarbs: _mealTotalCarbs,
      mealType: _selectedMealType,
      glucose: _enteredGlucose,
      activeInsulin: _activeInsulin,
    );
  }

  @override
  void dispose() {
    _recentDosesSub?.cancel();
    _tabController.dispose();
    _inputController.dispose();
    _inputFocusNode.dispose();
    _glucosaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (user == null) return Center(child: Text(l10n.calcMustLogin));

    return Column(
      children: [
        TabBar(
          controller: _tabController,
          labelColor: AppColors.primary(context),
          unselectedLabelColor: AppColors.textSecondary(context),
          indicatorColor: AppColors.primary(context),
          tabs: [
            Tab(
              icon: const ExcludeSemantics(child: Icon(Icons.scale)),
              text: l10n.calcTabGrams,
            ),
            Tab(
              icon: const ExcludeSemantics(child: Icon(Icons.restaurant_menu)),
              text: l10n.calcTabRations,
            ),
          ],
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: AppDimens.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StreamBuilder<List<Food>>(
                    stream: FoodRepository.watchFavoriteFoods(user!.uid),
                    builder: (context, snapshot) {
                      return CalculatorFavoritesRow(
                        favorites: snapshot.data ?? [],
                        selectedFoodName: _selectedFoodName,
                        onFoodSelected: (food) {
                          setState(() {
                            _selectedFoodName = food.displayName;
                            _selectedCarbsPer100g = food.carbsPer100g;
                            _selectedFatsPer100g = food.fatsPer100g ?? 0.0;
                            _selectedProteinsPer100g = food.proteinsPer100g ?? 0.0;
                            _calculateMacros();
                          });
                        },
                      );
                    },
                  ),

                  // ── Selected food info ──
                  if (_selectedFoodName != null) ...[
                    CalculatorSelectedFoodInfo(
                      foodName: _selectedFoodName!,
                      carbsPer100g: _selectedCarbsPer100g,
                    ),
                    const SizedBox(height: 12),
                  ],

                  CalculatorActionBar(
                    onSearchTap: _openFoodSearchSheet,
                    onScanTap: _openPhotoAnalyzer,
                  ),

                  const SizedBox(height: 24),

                  TextField(
                    controller: _inputController,
                    focusNode: _inputFocusNode,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (value) => _calculateMacros(),
                    enabled: _selectedFoodName != null,
                    decoration: InputDecoration(
                      labelText: !_isInverseMode
                          ? l10n.calcInputGramsLabel
                          : l10n.calcInputRationsLabel,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimens.radiusCard,
                        ),
                      ),
                      prefixIcon: Icon(
                        !_isInverseMode ? Icons.scale : Icons.restaurant_menu,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      suffixText: !_isInverseMode
                          ? l10n.calcInputGramsSuffix
                          : l10n.calcInputRationsSuffix,
                      filled: true,
                      fillColor: _selectedFoodName == null
                          ? AppColors.surfaceAlt(context)
                          : (AppColors.surfaceBg(context)),
                    ),
                  ),

                  const SizedBox(height: 48),

                  CalculatorResultDisplay(
                    isInverseMode: _isInverseMode,
                    totalCarbs: _totalCarbs,
                    totalRaciones: _totalRaciones,
                    calculatedGrams: _calculatedGrams,
                    foodName: _selectedFoodName,
                  ),

                  const SizedBox(height: 24),

                  ElevatedButton.icon(
                    onPressed: _canAddToMeal ? _addToMeal : null,
                    icon: const Icon(Icons.add_circle_outline),
                    label: Text(l10n.calcAddToPlate, style: AppTextStyles.sectionTitle),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppColors.primary(context),
                      foregroundColor: AppColors.onPrimary(context),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimens.radiusCard),
                      ),
                    ),
                  ),

                  if (_mealItems.isEmpty) ...[
                    const SizedBox(height: 16),
                    CalculatorEmptyPlateButtons(
                      onRepeatLastMeal: _repeatLastMeal,
                      onLoadTemplate: _loadTemplate,
                    ),
                  ],

                  if (_mealItems.isNotEmpty) ...[
                    const SizedBox(height: 32),
                    const Divider(thickness: 2),
                    const SizedBox(height: 16),
                    CalculatorPlateHeader(
                      onSaveAsTemplate: _saveAsTemplate,
                      onClear: _clearMeal,
                    ),
                    const SizedBox(height: 8),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _mealItems.length,
                      itemBuilder: (context, index) {
                        final plate = _mealItems[index];
                        return FoodItemRow(
                          itemId: plate.id,
                          foodName: plate.item.name,
                          grams: plate.item.grams,
                          carbs: plate.item.carbs,
                          rations: plate.item.raciones,
                          fats: plate.item.fats,
                          proteins: plate.item.proteins,
                          onDelete: () => _removeMealItem(index),
                        );
                      },
                    ),

                    const SizedBox(height: 8),

                    MealTypeChipSelector(
                      selected: _selectedMealType,
                      onChanged: (type) {
                        setState(() => _selectedMealType = type);
                        _saveLastMealType(type);
                      },
                      l10n: l10n,
                    ),

                    const SizedBox(height: 12),
                    DateTimePickerTile(
                      selectedTime: _selectedTime,
                      onChanged: (dt) {
                        setState(() => _customTime = dt);
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      mode: PickerMode.date,
                      label: l10n.calcDateLabel,
                    ),
                    const SizedBox(height: 8),
                    DateTimePickerTile(
                      selectedTime: _selectedTime,
                      onChanged: (dt) {
                        setState(() => _customTime = dt);
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      mode: PickerMode.time,
                      label: l10n.calcTimeLabel,
                    ),

                    const SizedBox(height: 24),
                    MealSummaryCard(
                      totalCarbs: _mealTotalCarbs,
                      totalRations: _mealTotalRaciones,
                      totalFats: _mealTotalFats,
                      totalProteins: _mealTotalProteins,
                      bolus: _currentBolus(),
                      mealTypeMissing: _selectedMealType == null,
                      glucoseController: _glucosaController,
                      onGlucoseChanged: (_) => setState(() {}),
                      insulinSettings: _insulinSettings,
                      settingsLoaded: _settingsLoaded,
                      onConfigureTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const InsulinSettingsPage(),
                          ),
                        ).then((_) => _loadInsulinSettings());
                      },
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: _saveMealToHistory,
                      icon: const Icon(Icons.save),
                      label: Text(l10n.calcSaveHistory, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: AppColors.primary(context),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimens.radiusCard)),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ], // spread if _mealItems.isNotEmpty
                ], // inner Column children
              ), // Column
            ), // Padding
          ), // SingleChildScrollView
        ), // Expanded
      ], // outer Column children
    ); // Column
  }
}

/// Pairs a persistable [MealItem] with an ephemeral UI id.
///
/// The id is used only for widget list keys and undo operations; it is never
/// persisted to Firestore. The nutritional data lives in [item].
class _PlateItem {
  const _PlateItem({required this.id, required this.item});

  final String id;
  final MealItem item;
}
