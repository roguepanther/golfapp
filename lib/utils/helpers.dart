import 'package:intl/intl.dart';

class AppHelpers {
  // Date formatting
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('MMM dd, yyyy HH:mm').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  // Duration formatting
  static String formatDuration(Duration duration) {
    int hours = duration.inHours;
    int minutes = duration.inMinutes % 60;
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }

  // Score formatting
  static String formatScore(int strokes, int par) {
    int difference = strokes - par;
    
    if (difference == 0) {
      return 'Par';
    } else if (difference < 0) {
      return '${difference.abs()} under par';
    } else {
      return '$difference over par';
    }
  }

  // Distance formatting
  static String formatDistance(double distance, String unit) {
    if (distance == distance.toInt()) {
      return '${distance.toInt()} $unit';
    } else {
      return '${distance.toStringAsFixed(1)} $unit';
    }
  }

  // Validation helpers
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  static bool isValidCourseName(String name) {
    return name.trim().isNotEmpty && name.length <= 50;
  }

  static bool isValidHoleDistance(double distance) {
    return distance >= 10 && distance <= 200;
  }

  // Error message helpers
  static String getFieldErrorMessage(String fieldName, String error) {
    return '$fieldName: $error';
  }

  // List helpers
  static List<T> addToList<T>(List<T> list, T item) {
    List<T> newList = List.from(list);
    newList.add(item);
    return newList;
  }

  static List<T> removeFromList<T>(List<T> list, T item) {
    List<T> newList = List.from(list);
    newList.remove(item);
    return newList;
  }

  static List<T> updateListItem<T>(List<T> list, int index, T newItem) {
    List<T> newList = List.from(list);
    newList[index] = newItem;
    return newList;
  }

  // Number helpers
  static int clampInt(int value, int min, int max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  static double clampDouble(double value, double min, double max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  // String helpers
  static String capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // Time helpers
  static bool isToday(DateTime date) {
    DateTime now = DateTime.now();
    return date.year == now.year &&
           date.month == now.month &&
           date.day == now.day;
  }

  static bool isYesterday(DateTime date) {
    DateTime yesterday = DateTime.now().subtract(Duration(days: 1));
    return date.year == yesterday.year &&
           date.month == yesterday.month &&
           date.day == yesterday.day;
  }

  static String getRelativeTime(DateTime date) {
    if (isToday(date)) {
      return 'Today';
    } else if (isYesterday(date)) {
      return 'Yesterday';
    } else {
      return formatDate(date);
    }
  }
}
