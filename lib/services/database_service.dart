import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/models.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collection references
  CollectionReference get _users => _firestore.collection('users');
  CollectionReference get _courses => _firestore.collection('courses');
  CollectionReference get _rounds => _firestore.collection('rounds');

  // User operations
  Future<void> createUser(AppUser user) async {
    await _users.doc(user.uid).set(user.toFirestore());
  }

  Future<void> updateUser(AppUser user) async {
    await _users.doc(user.uid).update(user.toFirestore());
  }

  Future<AppUser?> getUser(String uid) async {
    DocumentSnapshot doc = await _users.doc(uid).get();
    if (doc.exists) {
      return AppUser.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }

  // Course operations
  Future<String> createCourse(Course course) async {
    DocumentReference docRef = await _courses.add(course.toFirestore());
    return docRef.id;
  }

  Future<void> updateCourse(Course course) async {
    await _courses.doc(course.id).update(course.toFirestore());
  }

  Future<void> deleteCourse(String courseId) async {
    await _courses.doc(courseId).delete();
  }

  Future<Course?> getCourse(String courseId) async {
    DocumentSnapshot doc = await _courses.doc(courseId).get();
    if (doc.exists) {
      return Course.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }

  Stream<List<Course>> getUserCourses(String userId) {
    return _courses
        .where('createdBy', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Course.fromFirestore(
                doc.data() as Map<String, dynamic>, doc.id))
            .toList());
  }

  // Round operations
  Future<String> createRound(Round round) async {
    DocumentReference docRef = await _rounds.add(round.toFirestore());
    return docRef.id;
  }

  Future<void> updateRound(Round round) async {
    await _rounds.doc(round.id).update(round.toFirestore());
  }

  Future<void> deleteRound(String roundId) async {
    await _rounds.doc(roundId).delete();
  }

  Future<Round?> getRound(String roundId) async {
    DocumentSnapshot doc = await _rounds.doc(roundId).get();
    if (doc.exists) {
      return Round.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
    }
    return null;
  }

  Stream<List<Round>> getUserRounds(String userId) {
    return _rounds
        .where('userId', isEqualTo: userId)
        .orderBy('playedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Round.fromFirestore(
                doc.data() as Map<String, dynamic>, doc.id))
            .toList());
  }

  Stream<List<Round>> getCourseRounds(String courseId) {
    return _rounds
        .where('courseId', isEqualTo: courseId)
        .orderBy('playedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Round.fromFirestore(
                doc.data() as Map<String, dynamic>, doc.id))
            .toList());
  }

  // Statistics and analytics
  Future<Map<String, dynamic>> getUserStats(String userId) async {
    QuerySnapshot roundsSnapshot = await _rounds
        .where('userId', isEqualTo: userId)
        .orderBy('playedAt', descending: true)
        .get();

    List<Round> rounds = roundsSnapshot.docs
        .map((doc) => Round.fromFirestore(
            doc.data() as Map<String, dynamic>, doc.id))
        .toList();

    if (rounds.isEmpty) {
      return {
        'totalRounds': 0,
        'averageScore': 0.0,
        'bestRound': null,
        'totalStrokes': 0,
      };
    }

    int totalRounds = rounds.length;
    int totalStrokes = rounds.fold(0, (total, round) => total + round.totalStrokes);
    double averageScore = totalStrokes / totalRounds;
    
    Round bestRound = rounds.reduce((a, b) => 
        a.totalStrokes < b.totalStrokes ? a : b);

    return {
      'totalRounds': totalRounds,
      'averageScore': averageScore,
      'bestRound': bestRound,
      'totalStrokes': totalStrokes,
    };
  }

  Future<Map<String, dynamic>> getCourseStats(String courseId) async {
    QuerySnapshot roundsSnapshot = await _rounds
        .where('courseId', isEqualTo: courseId)
        .orderBy('playedAt', descending: true)
        .get();

    List<Round> rounds = roundsSnapshot.docs
        .map((doc) => Round.fromFirestore(
            doc.data() as Map<String, dynamic>, doc.id))
        .toList();

    if (rounds.isEmpty) {
      return {
        'totalRounds': 0,
        'averageScore': 0.0,
        'bestRound': null,
        'totalStrokes': 0,
      };
    }

    int totalRounds = rounds.length;
    int totalStrokes = rounds.fold(0, (total, round) => total + round.totalStrokes);
    double averageScore = totalStrokes / totalRounds;
    
    Round bestRound = rounds.reduce((a, b) => 
        a.totalStrokes < b.totalStrokes ? a : b);

    return {
      'totalRounds': totalRounds,
      'averageScore': averageScore,
      'bestRound': bestRound,
      'totalStrokes': totalStrokes,
    };
  }
}
