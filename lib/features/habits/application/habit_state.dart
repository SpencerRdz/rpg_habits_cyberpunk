import '../domain/habit.dart';

enum HabitStatus { initial, loading, success, failure }

class HabitState {
  const HabitState({
    required this.status,
    required this.habits,
    required this.errorMessage,
  });

  final HabitStatus status;
  final List<Habit> habits;
  final String? errorMessage;

  factory HabitState.initial() {
    return const HabitState(
      status: HabitStatus.initial,
      habits: [],
      errorMessage: null,
    );
  }

  HabitState copyWith({
    HabitStatus? status,
    List<Habit>? habits,
    String? errorMessage,
  }) {
    return HabitState(
      status: status ?? this.status,
      habits: habits ?? this.habits,
      errorMessage: errorMessage,
    );
  }
}
