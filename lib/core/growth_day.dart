DateTime sparkDay([DateTime? value]) {
  final now = value ?? DateTime.now();
  final shifted = now.hour < 4 ? now.subtract(const Duration(days: 1)) : now;
  return DateTime(shifted.year, shifted.month, shifted.day);
}

int sparkWeekOfYear([DateTime? value]) {
  final date = value ?? DateTime.now();
  final day = DateTime(date.year, date.month, date.day);
  final thursday = day.add(Duration(days: 4 - day.weekday));
  final januaryFourth = DateTime(thursday.year, 1, 4);
  final firstThursday = januaryFourth.add(
    Duration(days: 4 - januaryFourth.weekday),
  );
  return 1 + thursday.difference(firstThursday).inDays ~/ 7;
}
