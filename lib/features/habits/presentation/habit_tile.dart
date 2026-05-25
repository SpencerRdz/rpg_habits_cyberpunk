import 'package:flutter/material.dart';
import '../../../core/ui/cyberpunk_button.dart';
import '../../../core/ui/cyberpunk_card.dart';
import '../domain/habit.dart';

class HabitTile extends StatelessWidget {
  const HabitTile({
    super.key,
    required this.habit,
    required this.onToggle,
  });

  final Habit habit;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return CyberpunkCard(
      title: '${habit.emoji} ${habit.type.label}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            habit.title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: habit.streak / 14,
                  color: Colors.cyanAccent,
                  backgroundColor: Colors.white10,
                  minHeight: 6,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${habit.streak}d',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'XP ${habit.xpValue}  •  ${habit.completed ? 'Completado' : 'Pendiente'}',
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
              CyberpunkButton(
                label: habit.completed ? 'Revertir' : 'Completar',
                onPressed: onToggle,
                icon: Icon(
                  habit.completed ? Icons.undo : Icons.check,
                  size: 18,
                ),
                backgroundColor:
                    habit.completed ? Colors.orangeAccent : Colors.cyanAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
