
enum AttributeType {
  strength,
  mind,
  spirituality,
  productivity
}

class XpSystem {

  static int calculateXp({
    required int baseXp,
    required int streak,
    required double difficultyMultiplier,
  }) {

    final streakBonus = 1 + (streak * 0.05);

    final totalXp =
        baseXp * difficultyMultiplier * streakBonus;

    return totalXp.floor();
  }

  static int requiredXpForLevel(int level) {
    return (100 * level * level).floor();
  }
}
