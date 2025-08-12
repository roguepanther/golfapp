import 'hole.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Course {
  final String id;
  final String name;
  final String createdBy; // user uid
  final int numberOfHoles;
  final List<Hole> holes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Course({
    required this.id,
    required this.name,
    required this.createdBy,
    required this.numberOfHoles,
    required this.holes,
    required this.createdAt,
    required this.updatedAt,
  });

  // Create from Firestore document
  factory Course.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Course(
      id: documentId,
      name: data['name'] ?? '',
      createdBy: data['createdBy'] ?? '',
      numberOfHoles: data['numberOfHoles'] ?? 0,
      holes: (data['holes'] as List<dynamic>?)
              ?.map((holeData) => Hole.fromFirestore(holeData))
              .toList() ??
          [],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  // Convert to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'createdBy': createdBy,
      'numberOfHoles': numberOfHoles,
      'holes': holes.map((hole) => hole.toFirestore()).toList(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  // Create a copy with updated fields
  Course copyWith({
    String? id,
    String? name,
    String? createdBy,
    int? numberOfHoles,
    List<Hole>? holes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Course(
      id: id ?? this.id,
      name: name ?? this.name,
      createdBy: createdBy ?? this.createdBy,
      numberOfHoles: numberOfHoles ?? this.numberOfHoles,
      holes: holes ?? this.holes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Get total par for the course
  int get totalPar => holes.fold(0, (total, hole) => total + hole.par);

  // Get total distance for the course
  double get totalDistance => holes.fold(0.0, (total, hole) => total + hole.distance);

  @override
  String toString() {
    return 'Course(id: $id, name: $name, createdBy: $createdBy, numberOfHoles: $numberOfHoles, holes: $holes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Course &&
        other.id == id &&
        other.name == name &&
        other.createdBy == createdBy &&
        other.numberOfHoles == numberOfHoles &&
        other.holes == holes &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        createdBy.hashCode ^
        numberOfHoles.hashCode ^
        holes.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
