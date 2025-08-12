import 'hole_score.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Round {
  final String id;
  final String courseId;
  final String userId;
  final DateTime playedAt;
  final List<HoleScore> scores;
  final int totalStrokes;
  final Duration duration;
  final String notes; // optional

  Round({
    required this.id,
    required this.courseId,
    required this.userId,
    required this.playedAt,
    required this.scores,
    required this.totalStrokes,
    required this.duration,
    this.notes = '',
  });

  // Create from Firestore document
  factory Round.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Round(
      id: documentId,
      courseId: data['courseId'] ?? '',
      userId: data['userId'] ?? '',
      playedAt: (data['playedAt'] as Timestamp).toDate(),
      scores: (data['scores'] as List<dynamic>?)
              ?.map((scoreData) => HoleScore.fromFirestore(scoreData))
              .toList() ??
          [],
      totalStrokes: data['totalStrokes'] ?? 0,
      duration: Duration(seconds: data['durationSeconds'] ?? 0),
      notes: data['notes'] ?? '',
    );
  }

  // Convert to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'courseId': courseId,
      'userId': userId,
      'playedAt': playedAt,
      'scores': scores.map((score) => score.toFirestore()).toList(),
      'totalStrokes': totalStrokes,
      'durationSeconds': duration.inSeconds,
      'notes': notes,
    };
  }

  // Create a copy with updated fields
  Round copyWith({
    String? id,
    String? courseId,
    String? userId,
    DateTime? playedAt,
    List<HoleScore>? scores,
    int? totalStrokes,
    Duration? duration,
    String? notes,
  }) {
    return Round(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      userId: userId ?? this.userId,
      playedAt: playedAt ?? this.playedAt,
      scores: scores ?? this.scores,
      totalStrokes: totalStrokes ?? this.totalStrokes,
      duration: duration ?? this.duration,
      notes: notes ?? this.notes,
    );
  }

  // Get score for a specific hole
  HoleScore? getScoreForHole(int holeNumber) {
    try {
      return scores.firstWhere((score) => score.holeNumber == holeNumber);
    } catch (e) {
      return null;
    }
  }

  // Check if round is complete (all holes have scores)
  bool get isComplete => scores.isNotEmpty;

  // Get best hole score
  int get bestHoleScore => scores.isEmpty ? 0 : scores.map((s) => s.strokes).reduce((a, b) => a < b ? a : b);

  // Get worst hole score
  int get worstHoleScore => scores.isEmpty ? 0 : scores.map((s) => s.strokes).reduce((a, b) => a > b ? a : b);

  // Get average score per hole
  double get averageScorePerHole => scores.isEmpty ? 0.0 : totalStrokes / scores.length;

  @override
  String toString() {
    return 'Round(id: $id, courseId: $courseId, userId: $userId, playedAt: $playedAt, scores: $scores, totalStrokes: $totalStrokes, duration: $duration, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Round &&
        other.id == id &&
        other.courseId == courseId &&
        other.userId == userId &&
        other.playedAt == playedAt &&
        other.scores == scores &&
        other.totalStrokes == totalStrokes &&
        other.duration == duration &&
        other.notes == notes;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        courseId.hashCode ^
        userId.hashCode ^
        playedAt.hashCode ^
        scores.hashCode ^
        totalStrokes.hashCode ^
        duration.hashCode ^
        notes.hashCode;
  }
}
