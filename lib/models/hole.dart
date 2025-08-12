class Hole {
  final int number;
  final int index;
  final double distance;
  final String unit; // 'meters' or 'yards'
  final int par; // typically 3 for pitch & putt

  Hole({
    required this.number,
    required this.index,
    required this.distance,
    required this.unit,
    required this.par,
  });

  // Create from Firestore document
  factory Hole.fromFirestore(Map<String, dynamic> data) {
    return Hole(
      number: data['number'] ?? 0,
      index: data['index'] ?? 0,
      distance: (data['distance'] ?? 0.0).toDouble(),
      unit: data['unit'] ?? 'meters',
      par: data['par'] ?? 3,
    );
  }

  // Convert to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'number': number,
      'index': index,
      'distance': distance,
      'unit': unit,
      'par': par,
    };
  }

  // Create a copy with updated fields
  Hole copyWith({
    int? number,
    int? index,
    double? distance,
    String? unit,
    int? par,
  }) {
    return Hole(
      number: number ?? this.number,
      index: index ?? this.index,
      distance: distance ?? this.distance,
      unit: unit ?? this.unit,
      par: par ?? this.par,
    );
  }

  @override
  String toString() {
    return 'Hole(number: $number, index: $index, distance: $distance $unit, par: $par)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Hole &&
        other.number == number &&
        other.index == index &&
        other.distance == distance &&
        other.unit == unit &&
        other.par == par;
  }

  @override
  int get hashCode {
    return number.hashCode ^
        index.hashCode ^
        distance.hashCode ^
        unit.hashCode ^
        par.hashCode;
  }
}
