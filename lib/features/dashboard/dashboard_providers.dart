import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../habits/domain/habit.dart';
import '../habits/habits_providers.dart';
import '../rpg/xp_system.dart';

final dashboardStatsProvider = Provider<DashboardStats>((ref) {
  final habitState = ref.watch(habitNotifierProvider);
  final habits = habitState.habits;

  final strengthXp = habits
      .where((habit) => habit.type == HabitType.strength)
      .fold<int>(0, (sum, habit) => sum + habit.xpValue);
  final mindXp = habits
      .where((habit) => habit.type == HabitType.mind)
      .fold<int>(0, (sum, habit) => sum + habit.xpValue);
  final spiritualityXp = habits
      .where((habit) => habit.type == HabitType.spirituality)
      .fold<int>(0, (sum, habit) => sum + habit.xpValue);
  final productivityXp = habits
      .where((habit) => habit.type == HabitType.productivity)
      .fold<int>(0, (sum, habit) => sum + habit.xpValue);

  final totalXp = strengthXp + mindXp + spiritualityXp + productivityXp;
  final level = max(1, sqrt(totalXp / 100).floor());
  final currentLevelXp = XpSystem.requiredXpForLevel(level - 1);
  final nextLevelXp = XpSystem.requiredXpForLevel(level);
  final levelProgress = nextLevelXp == currentLevelXp
      ? 0.0
      : ((totalXp - currentLevelXp) / (nextLevelXp - currentLevelXp))
          .clamp(0.0, 1.0);

  return DashboardStats(
    totalXp: totalXp,
    currentLevel: level,
    levelProgress: levelProgress,
    strengthXp: strengthXp,
    mindXp: mindXp,
    spiritualityXp: spiritualityXp,
    productivityXp: productivityXp,
    completedHabits: habits.where((habit) => habit.completed).length,
    pendingHabits: habits.where((habit) => !habit.completed).length,
    totalHabits: habits.length,
  );
});

class DashboardStats {
  DashboardStats({
    required this.totalXp,
    required this.currentLevel,
    required this.levelProgress,
    required this.strengthXp,
    required this.mindXp,
    required this.spiritualityXp,
    required this.productivityXp,
    required this.completedHabits,
    required this.pendingHabits,
    required this.totalHabits,
  });

  final int totalXp;
  final int currentLevel;
  final double levelProgress;
  final int strengthXp;
  final int mindXp;
  final int spiritualityXp;
  final int productivityXp;
  final int completedHabits;
  final int pendingHabits;
  final int totalHabits;
}
