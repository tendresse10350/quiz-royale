class Achievement {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int requiredValue;

  const Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.requiredValue,
  });

  static const List<Achievement> all = [
    Achievement(
      id: 'first_steps',
      name: 'Premiers pas',
      description: '100 bonnes réponses cumulées',
      icon: '👣',
      requiredValue: 100,
    ),
    Achievement(
      id: 'competitor',
      name: 'Compétiteur',
      description: '10 victoires en mode Multijoueur',
      icon: '🏆',
      requiredValue: 10,
    ),
    Achievement(
      id: 'dedicated',
      name: 'Assidu',
      description: '50 parties jouées',
      icon: '🎮',
      requiredValue: 50,
    ),
    Achievement(
      id: 'perfectionist',
      name: 'Perfectionniste',
      description: 'Gagner une manche sans erreur',
      icon: '💎',
      requiredValue: 1,
    ),
    Achievement(
      id: 'speed_demon',
      name: 'Démon de rapidité',
      description: 'Répondre correctement en moins de 2s',
      icon: '⚡',
      requiredValue: 20,
    ),
    Achievement(
      id: 'scholar',
      name: 'Érudit',
      description: '500 bonnes réponses',
      icon: '📚',
      requiredValue: 500,
    ),
    Achievement(
      id: 'royal',
      name: 'Royal',
      description: 'Atteindre le niveau 50',
      icon: '👑',
      requiredValue: 50,
    ),
    Achievement(
      id: 'socialite',
      name: 'Sociable',
      description: 'Avoir 20 amis',
      icon: '🤝',
      requiredValue: 20,
    ),
    Achievement(
      id: 'combo_master',
      name: 'Maître du combo',
      description: 'Atteindre un combo x5',
      icon: '🔥',
      requiredValue: 5,
    ),
    Achievement(
      id: 'finalist',
      name: 'Finaliste',
      description: 'Gagner le Défi Royal',
      icon: '💫',
      requiredValue: 1,
    ),
  ];

  static Achievement? findById(String id) {
    return all.firstWhere((a) => a.id == id, orElse: () => all.first);
  }

  static List<Achievement> checkNewAchievements(
    int correctAnswers,
    int wins,
    int gamesPlayed,
    int level,
    int friendCount,
    int maxCombo,
    int finalesWon,
  ) {
    List<Achievement> newOnes = [];
    if (correctAnswers >= 100) newOnes.add(all[0]);
    if (wins >= 10) newOnes.add(all[1]);
    if (gamesPlayed >= 50) newOnes.add(all[2]);
    if (maxCombo >= 5) newOnes.add(all[3]);
    if (correctAnswers >= 500) newOnes.add(all[5]);
    if (level >= 50) newOnes.add(all[6]);
    if (friendCount >= 20) newOnes.add(all[7]);
    if (maxCombo >= 5) newOnes.add(all[8]);
    if (finalesWon >= 1) newOnes.add(all[9]);
    return newOnes;
  }
}
