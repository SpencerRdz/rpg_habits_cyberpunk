import '../domain/habits_repository.dart';
import '../domain/habit.dart';
import 'habits_remote_datasource.dart';

class HabitsRepositoryImpl implements HabitsRepository {
  HabitsRepositoryImpl(this.datasource);

  final HabitsRemoteDatasource datasource;

  @override
  Future<List<Habit>> fetchHabits() {
    return datasource.fetchHabits();
  }

  @override
  Future<void> toggleCompletion(String habitId, bool completed) {
    return datasource.toggleCompletion(habitId, completed);
  }
}
