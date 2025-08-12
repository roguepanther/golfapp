class HoleScore {
  final int holeNumber;
  final int strokes;
  final String notes; // optional

  HoleScore({
    required this.holeNumber,
    required this.strokes,
    this.notes = '',
  });

  // Create from Firestore document
  factory HoleScore.fromFirestore(Map<String, dynamic> data) {
    return HoleScore(
      holeNumber: data['holeNumber'] ?? 0,
      strokes: data['strokes'] ?? 0,
      notes: data['notes'] ?? '',
    );
  }

  // Convert to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'holeNumber': holeNumber,
      'strokes': strokes,
      'notes': notes,
    };
  }

  // Create a copy with updated fields
  HoleScore copyWith({
    int? holeNumber,
    int? strokes,
    String? notes,
  }) {
    return HoleScore(
      holeNumber: holeNumber ?? this.holeNumber,
      strokes: strokes ?? this.strokes,
      notes: notes ?? this.notes,
    );
  }

  // Check if the score is under par (assuming par 3 for pitch & putt)
  bool get isUnderPar => strokes < 3;
  bool get isPar => strokes == 3;
  bool get isOverPar => strokes > 3;

  @override
  String toString() {
    return 'HoleScore(holeNumber: $holeNumber, strokes: $strokes, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HoleScore &&
        other.holeNumber == holeNumber &&
        other.strokes == strokes &&
        other.notes == notes;
  }

  @override
  int get hashCode {
    return holeNumber.hashCode ^ strokes.hashCode ^ notes.hashCode;
  }
}
