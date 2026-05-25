import 'package:supabase_flutter/supabase_flutter.dart';
import '../domain/habit.dart';

class HabitsRemoteDatasource {
  HabitsRemoteDatasource(this.client);

  final SupabaseClient client;

  Future<List<Habit>> fetchHabits() async {
    final data =
        await client.from('habits').select().order('type', ascending: true);
    final rows = data as List<dynamic>?;

    return rows
            ?.map((raw) => Habit.fromMap(Map<String, dynamic>.from(raw as Map)))
            .toList() ??
        [];
  }

  Future<void> toggleCompletion(String habitId, bool completed) async {
    await client
        .from('habits')
        .update({'completed': completed}).eq('id', habitId);
  }
}
