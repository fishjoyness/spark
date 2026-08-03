class GrowthProfile {
  final String futureSelf;
  final List<String> commitments;
  final String desiredChange;
  final DateTime createdAt;

  const GrowthProfile({
    required this.futureSelf,
    required this.commitments,
    required this.desiredChange,
    required this.createdAt,
  });

  Map<String, Object> toMap() => {
    'futureSelf': futureSelf,
    'commitments': commitments,
    'desiredChange': desiredChange,
    'createdAt': createdAt.toIso8601String(),
  };

  factory GrowthProfile.fromMap(Map<Object?, Object?> map) {
    final rawCommitments = map['commitments'];
    return GrowthProfile(
      futureSelf: map['futureSelf'] as String? ?? '',
      commitments: rawCommitments is List
          ? rawCommitments.whereType<String>().toList()
          : const [],
      desiredChange: map['desiredChange'] as String? ?? '',
      createdAt:
          DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
