import 'habit.dart';

abstract class HabitsRepository {
  Future<List<Habit>> fetchHabits();
  Future<void> toggleCompletion(String habitId, bool completed);
}
