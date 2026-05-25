enum HabitType {
  strength,
  mind,
  spirituality,
  productivity,
}

extension HabitTypeX on HabitType {
  String get label {
    switch (this) {
      case HabitType.strength:
        return 'Fuerza';
      case HabitType.mind:
        return 'Mente';
      case HabitType.spirituality:
        return 'Espiritualidad';
      case HabitType.productivity:
        return 'Productividad';
    }
  }

  String get emoji {
    switch (this) {
      case HabitType.strength:
        return '💪';
      case HabitType.mind:
        return '🧠';
      case HabitType.spirituality:
        return '🕊';
      case HabitType.productivity:
        return '⚡';
    }
  }
}

class Habit {
  const Habit({
    required this.id,
    required this.title,
    required this.type,
    required this.baseXp,
    required this.streak,
    required this.completed,
  });

  final String id;
  final String title;
  final HabitType type;
  final int baseXp;
  final int streak;
  final bool completed;

  int get xpValue {
    final streakBonus = 1 + (streak * 0.05);
    return (baseXp * streakBonus).floor();
  }

  String get emoji => type.emoji;

  Habit copyWith({
    String? id,
    String? title,
    HabitType? type,
    int? baseXp,
    int? streak,
    bool? completed,
  }) {
    return Habit(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      baseXp: baseXp ?? this.baseXp,
      streak: streak ?? this.streak,
      completed: completed ?? this.completed,
    );
  }

  factory Habit.fromMap(Map<String, dynamic> map) {
    final typeString = (map['type'] ?? '').toString().toLowerCase();
    HabitType type;

    switch (typeString) {
      case 'strength':
        type = HabitType.strength;
        break;
      case 'mind':
        type = HabitType.mind;
        break;
      case 'spirituality':
        type = HabitType.spirituality;
        break;
      case 'productivity':
      default:
        type = HabitType.productivity;
    }

    return Habit(
      id: map['id']?.toString() ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      title: map['title']?.toString() ?? 'Hábito misterioso',
      type: type,
      baseXp: int.tryParse(map['base_xp']?.toString() ?? '') ?? 50,
      streak: int.tryParse(map['streak']?.toString() ?? '') ?? 0,
      completed:
          map['completed'] == true || map['completed']?.toString() == 'true',
    );
  }

  static List<Habit> sampleHabits() {
    return const [
      Habit(
        id: 'habit_1',
        title: 'Entrenamiento de fuerza',
        type: HabitType.strength,
        baseXp: 80,
        streak: 4,
        completed: false,
      ),
      Habit(
        id: 'habit_2',
        title: 'Lectura profunda',
        type: HabitType.mind,
        baseXp: 60,
        streak: 7,
        completed: true,
      ),
      Habit(
        id: 'habit_3',
        title: 'Meditación matutina',
        type: HabitType.spirituality,
        baseXp: 40,
        streak: 3,
        completed: false,
      ),
      Habit(
        id: 'habit_4',
        title: 'Entrega de tareas',
        type: HabitType.productivity,
        baseXp: 90,
        streak: 12,
        completed: false,
      ),
    ];
  }
}
