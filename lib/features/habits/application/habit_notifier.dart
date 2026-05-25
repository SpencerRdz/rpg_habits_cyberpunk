import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/habit.dart';
import '../domain/habits_repository.dart';
import 'habit_state.dart';

class HabitNotifier extends StateNotifier<HabitState> {
  HabitNotifier(this._repository) : super(HabitState.initial()) {
    _initialize();
  }

  final HabitsRepository _repository;

  Future<void> _initialize() async {
    await loadHabits();
  }

  Future<void> loadHabits() async {
    state = state.copyWith(status: HabitStatus.loading, errorMessage: null);

    try {
      final habits = await _repository.fetchHabits();
      state = state.copyWith(status: HabitStatus.success, habits: habits);
    } catch (error) {
      state = state.copyWith(
        status: HabitStatus.failure,
        habits: Habit.sampleHabits(),
        errorMessage: error.toString(),
      );
    }
  }

  Future<void> toggleComplete(Habit habit) async {
    final updated = habit.copyWith(completed: !habit.completed);
    state = state.copyWith(
      habits: state.habits.map((item) {
        return item.id == habit.id ? updated : item;
      }).toList(),
    );

    try {
      await _repository.toggleCompletion(habit.id, updated.completed);
    } catch (_) {
      state = state.copyWith(
        habits: state.habits.map((item) {
          return item.id == habit.id ? habit : item;
        }).toList(),
        errorMessage: 'No se pudo actualizar el hábito en Supabase.',
      );
    }
  }
}
