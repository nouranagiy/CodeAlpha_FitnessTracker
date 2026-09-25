import 'dart:async';

import 'package:pedometer/pedometer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StepCounterService {
  static const _dateKeyName = 'step_counter_date';
  static const _baseKey = 'step_counter_base';
  static const _todayKey = 'step_counter_today';
  static const _initializedKey = 'step_counter_initialized';

  StreamSubscription<StepCount>? _subscription;
  int _baseSteps = 0;
  int _todaySteps = 0;

  Future<void> start({
    required void Function(int steps) onStepsChanged,
    required void Function(String error) onError,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final today = _dayStamp(DateTime.now());
    final isNewDay =
        prefs.getString(_dateKeyName) != today || !prefs.containsKey(_baseKey);

    if (isNewDay) {
      _baseSteps = 0;
      _todaySteps = 0;
      await prefs.setString(_dateKeyName, today);
      await prefs.setInt(_baseKey, 0);
      await prefs.setBool(_initializedKey, false);
    } else {
      _baseSteps = prefs.getInt(_baseKey) ?? 0;
      _todaySteps = prefs.getInt(_todayKey) ?? 0;
    }

    await _subscription?.cancel();
    _subscription = Pedometer.stepCountStream.listen(
      (event) async => _onStepCount(event, prefs, onStepsChanged),
      onError: (_) => onError('Step counter is not available on this device.'),
      cancelOnError: false,
    );
  }

  Future<void> _onStepCount(
    StepCount event,
    SharedPreferences prefs,
    void Function(int steps) onStepsChanged,
  ) async {
    final isInitialized = prefs.getBool(_initializedKey) ?? false;

    if (!isInitialized) {
      _baseSteps = event.steps;
      _todaySteps = 0;
      await prefs.setInt(_baseKey, _baseSteps);
      await prefs.setBool(_initializedKey, true);
      onStepsChanged(_todaySteps);
      return;
    }

    _todaySteps = (event.steps - _baseSteps).clamp(0, 1 << 31);
    await prefs.setInt(_todayKey, _todaySteps);
    onStepsChanged(_todaySteps);
  }

  static String _dayStamp(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  void dispose() {
    _subscription?.cancel();
    _subscription = null;
  }
}
