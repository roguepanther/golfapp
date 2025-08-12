class AppConstants {
  // App information
  static const String appName = 'Pitch & Putt Tracker';
  static const String appVersion = '1.0.0';
  
  // Firebase collection names
  static const String usersCollection = 'users';
  static const String coursesCollection = 'courses';
  static const String roundsCollection = 'rounds';
  
  // Default values
  static const int defaultPar = 3;
  static const String defaultUnit = 'meters';
  static const int defaultNumberOfHoles = 9;
  
  // Validation constants
  static const int minPasswordLength = 6;
  static const int maxCourseNameLength = 50;
  static const int maxHoleDistance = 200; // meters
  static const int minHoleDistance = 10; // meters
  
  // UI constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  
  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Error messages
  static const String genericErrorMessage = 'Something went wrong. Please try again.';
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String validationErrorMessage = 'Please check your input and try again.';
  
  // Success messages
  static const String courseCreatedMessage = 'Course created successfully!';
  static const String roundSavedMessage = 'Round saved successfully!';
  static const String profileUpdatedMessage = 'Profile updated successfully!';
}

class DistanceUnits {
  static const String meters = 'meters';
  static const String yards = 'yards';
  
  static const List<String> availableUnits = [meters, yards];
  
  static double convert(double value, String fromUnit, String toUnit) {
    if (fromUnit == toUnit) return value;
    
    if (fromUnit == meters && toUnit == yards) {
      return value * 1.09361;
    } else if (fromUnit == yards && toUnit == meters) {
      return value * 0.9144;
    }
    
    return value;
  }
}

class CourseTemplates {
  static const Map<String, List<Map<String, dynamic>>> templates = {
    '9 Hole Standard': [
      {'number': 1, 'index': 1, 'distance': 50, 'unit': 'meters', 'par': 3},
      {'number': 2, 'index': 2, 'distance': 45, 'unit': 'meters', 'par': 3},
      {'number': 3, 'index': 3, 'distance': 60, 'unit': 'meters', 'par': 3},
      {'number': 4, 'index': 4, 'distance': 40, 'unit': 'meters', 'par': 3},
      {'number': 5, 'index': 5, 'distance': 55, 'unit': 'meters', 'par': 3},
      {'number': 6, 'index': 6, 'distance': 35, 'unit': 'meters', 'par': 3},
      {'number': 7, 'index': 7, 'distance': 65, 'unit': 'meters', 'par': 3},
      {'number': 8, 'index': 8, 'distance': 42, 'unit': 'meters', 'par': 3},
      {'number': 9, 'index': 9, 'distance': 48, 'unit': 'meters', 'par': 3},
    ],
    '18 Hole Standard': [
      {'number': 1, 'index': 1, 'distance': 50, 'unit': 'meters', 'par': 3},
      {'number': 2, 'index': 2, 'distance': 45, 'unit': 'meters', 'par': 3},
      {'number': 3, 'index': 3, 'distance': 60, 'unit': 'meters', 'par': 3},
      {'number': 4, 'index': 4, 'distance': 40, 'unit': 'meters', 'par': 3},
      {'number': 5, 'index': 5, 'distance': 55, 'unit': 'meters', 'par': 3},
      {'number': 6, 'index': 6, 'distance': 35, 'unit': 'meters', 'par': 3},
      {'number': 7, 'index': 7, 'distance': 65, 'unit': 'meters', 'par': 3},
      {'number': 8, 'index': 8, 'distance': 42, 'unit': 'meters', 'par': 3},
      {'number': 9, 'index': 9, 'distance': 48, 'unit': 'meters', 'par': 3},
      {'number': 10, 'index': 10, 'distance': 52, 'unit': 'meters', 'par': 3},
      {'number': 11, 'index': 11, 'distance': 38, 'unit': 'meters', 'par': 3},
      {'number': 12, 'index': 12, 'distance': 58, 'unit': 'meters', 'par': 3},
      {'number': 13, 'index': 13, 'distance': 43, 'unit': 'meters', 'par': 3},
      {'number': 14, 'index': 14, 'distance': 56, 'unit': 'meters', 'par': 3},
      {'number': 15, 'index': 15, 'distance': 37, 'unit': 'meters', 'par': 3},
      {'number': 16, 'index': 16, 'distance': 62, 'unit': 'meters', 'par': 3},
      {'number': 17, 'index': 17, 'distance': 44, 'unit': 'meters', 'par': 3},
      {'number': 18, 'index': 18, 'distance': 50, 'unit': 'meters', 'par': 3},
    ],
  };
}
