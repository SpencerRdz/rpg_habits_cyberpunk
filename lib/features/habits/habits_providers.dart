import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/supabase/supabase_provider.dart';
import 'application/habit_notifier.dart';
import 'application/habit_state.dart';
import 'data/habits_remote_datasource.dart';
import 'data/habits_repository_impl.dart';
import 'domain/habits_repository.dart';

final habitsRepositoryProvider = Provider<HabitsRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return HabitsRepositoryImpl(HabitsRemoteDatasource(client));
});

final habitNotifierProvider =
    StateNotifierProvider<HabitNotifier, HabitState>((ref) {
  return HabitNotifier(ref.watch(habitsRepositoryProvider));
});
