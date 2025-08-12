import 'constants.dart';

class AppValidators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    
    return null;
  }

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    
    if (value.length < AppConstants.minPasswordLength) {
      return 'Password must be at least ${AppConstants.minPasswordLength} characters';
    }
    
    return null;
  }

  // Confirm password validation
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    
    if (value != password) {
      return 'Passwords do not match';
    }
    
    return null;
  }

  // Display name validation
  static String? validateDisplayName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Display name is required';
    }
    
    if (value.trim().length < 2) {
      return 'Display name must be at least 2 characters';
    }
    
    if (value.trim().length > 30) {
      return 'Display name must be less than 30 characters';
    }
    
    return null;
  }

  // Course name validation
  static String? validateCourseName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Course name is required';
    }
    
    if (value.trim().length < 2) {
      return 'Course name must be at least 2 characters';
    }
    
    if (value.trim().length > AppConstants.maxCourseNameLength) {
      return 'Course name must be less than ${AppConstants.maxCourseNameLength} characters';
    }
    
    return null;
  }

  // Number of holes validation
  static String? validateNumberOfHoles(String? value) {
    if (value == null || value.isEmpty) {
      return 'Number of holes is required';
    }
    
    int? holes = int.tryParse(value);
    if (holes == null) {
      return 'Please enter a valid number';
    }
    
    if (holes < 1 || holes > 36) {
      return 'Number of holes must be between 1 and 36';
    }
    
    return null;
  }

  // Hole distance validation
  static String? validateHoleDistance(String? value) {
    if (value == null || value.isEmpty) {
      return 'Distance is required';
    }
    
    double? distance = double.tryParse(value);
    if (distance == null) {
      return 'Please enter a valid distance';
    }
    
    if (distance < AppConstants.minHoleDistance || 
        distance > AppConstants.maxHoleDistance) {
      return 'Distance must be between ${AppConstants.minHoleDistance} and ${AppConstants.maxHoleDistance} meters';
    }
    
    return null;
  }

  // Hole par validation
  static String? validateHolePar(String? value) {
    if (value == null || value.isEmpty) {
      return 'Par is required';
    }
    
    int? par = int.tryParse(value);
    if (par == null) {
      return 'Please enter a valid par';
    }
    
    if (par < 1 || par > 6) {
      return 'Par must be between 1 and 6';
    }
    
    return null;
  }

  // Hole number validation
  static String? validateHoleNumber(String? value, int maxHoles) {
    if (value == null || value.isEmpty) {
      return 'Hole number is required';
    }
    
    int? holeNumber = int.tryParse(value);
    if (holeNumber == null) {
      return 'Please enter a valid hole number';
    }
    
    if (holeNumber < 1 || holeNumber > maxHoles) {
      return 'Hole number must be between 1 and $maxHoles';
    }
    
    return null;
  }

  // Stroke count validation
  static String? validateStrokes(String? value) {
    if (value == null || value.isEmpty) {
      return 'Stroke count is required';
    }
    
    int? strokes = int.tryParse(value);
    if (strokes == null) {
      return 'Please enter a valid stroke count';
    }
    
    if (strokes < 1 || strokes > 20) {
      return 'Stroke count must be between 1 and 20';
    }
    
    return null;
  }

  // Notes validation
  static String? validateNotes(String? value) {
    if (value == null) return null;
    
    if (value.length > 500) {
      return 'Notes must be less than 500 characters';
    }
    
    return null;
  }

  // Generic required field validation
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    
    return null;
  }

  // Generic length validation
  static String? validateLength(String? value, String fieldName, int minLength, int maxLength) {
    if (value == null) return null;
    
    if (value.trim().length < minLength) {
      return '$fieldName must be at least $minLength characters';
    }
    
    if (value.trim().length > maxLength) {
      return '$fieldName must be less than $maxLength characters';
    }
    
    return null;
  }

  // Generic number range validation
  static String? validateNumberRange(String? value, String fieldName, double min, double max) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    
    double? number = double.tryParse(value);
    if (number == null) {
      return 'Please enter a valid $fieldName';
    }
    
    if (number < min || number > max) {
      return '$fieldName must be between $min and $max';
    }
    
    return null;
  }
}
