import 'package:flutter/material.dart';

enum DecisionStatus { cooling, thinking, decided, review }

extension DecisionStatusView on DecisionStatus {
  String get label => switch (this) {
    DecisionStatus.cooling => '冷静期',
    DecisionStatus.thinking => '分析中',
    DecisionStatus.decided => '已决定',
    DecisionStatus.review => '待回望',
  };

  Color get color => switch (this) {
    DecisionStatus.cooling => const Color(0xFFD99A62),
    DecisionStatus.thinking => const Color(0xFF4D9BC6),
    DecisionStatus.decided => const Color(0xFF73A98D),
    DecisionStatus.review => const Color(0xFF8E83B8),
  };

  IconData get icon => switch (this) {
    DecisionStatus.cooling => Icons.hourglass_bottom_rounded,
    DecisionStatus.thinking => Icons.psychology_alt_outlined,
    DecisionStatus.decided => Icons.check_circle_outline_rounded,
    DecisionStatus.review => Icons.replay_rounded,
  };
}

class DecisionReflection {
  final String content;
  final String date;

  const DecisionReflection({required this.content, required this.date});
}

class FutureMessage {
  final String content;
  final String delivery;

  const FutureMessage({required this.content, required this.delivery});
}

class DecisionRecord {
  final String id;
  final String title;
  final String whyNow;
  final String noAction;
  final String horizon;
  final DecisionStatus status;
  final String createdAt;
  final String coolingRemaining;
  final String? finalChoice;
  final String? outcome;
  final List<DecisionReflection> reflections;
  final List<FutureMessage> futureMessages;

  const DecisionRecord({
    required this.id,
    required this.title,
    required this.whyNow,
    required this.noAction,
    required this.horizon,
    required this.status,
    required this.createdAt,
    this.coolingRemaining = '',
    this.finalChoice,
    this.outcome,
    this.reflections = const [],
    this.futureMessages = const [],
  });

  DecisionRecord copyWith({
    DecisionStatus? status,
    String? finalChoice,
    String? outcome,
    List<DecisionReflection>? reflections,
    List<FutureMessage>? futureMessages,
  }) => DecisionRecord(
    id: id,
    title: title,
    whyNow: whyNow,
    noAction: noAction,
    horizon: horizon,
    status: status ?? this.status,
    createdAt: createdAt,
    coolingRemaining: coolingRemaining,
    finalChoice: finalChoice ?? this.finalChoice,
    outcome: outcome ?? this.outcome,
    reflections: reflections ?? this.reflections,
    futureMessages: futureMessages ?? this.futureMessages,
  );
}
