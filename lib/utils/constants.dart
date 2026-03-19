import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Task Manager';
  static const String appVersion = '1.0.0';

  // Colors
  static const Color primaryColor = Color(0xFF6C63FF);
  static const Color secondaryColor = Color(0xFF4A42B8);
  static const Color accentColor = Color(0xFFFF6B6B);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color warningColor = Color(0xFFFFC107);
  static const Color errorColor = Color(0xFFF44336);

  // Category Colors
  static const Map<String, Color> categoryColors = {
    'Healthy': Colors.green,
    'Design': Colors.purple,
    'Job': Colors.blue,
    'Education': Colors.orange,
    'Sport': Colors.red,
    'More': Colors.grey,
  };

  // Category Icons
  static const Map<String, IconData> categoryIcons = {
    'Healthy': Icons.favorite_outline,
    'Design': Icons.design_services_outlined,
    'Job': Icons.work_outline,
    'Education': Icons.school_outlined,
    'Sport': Icons.sports_soccer_outlined,
    'More': Icons.more_horiz,
  };

  // Categories List
  static const List<String> categories = [
    'Healthy',
    'Design',
    'Job',
    'Education',
    'Sport',
    'More',
  ];

  // Storage
  static const String storageBucket = 'task-attachments';
  static const String storagePath = 'task_files';

  // Database Tables
  static const String tasksTable = 'tasks';
  static const String taskFilesTable = 'task_files';

  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);

  // Padding & Margins
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingExtraLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusExtraLarge = 24.0;
  static const double radiusCircular = 100.0;

  // Font Sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeExtraLarge = 18.0;
  static const double fontSizeHeading = 20.0;
  static const double fontSizeTitle = 24.0;

  // Shadows
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.grey.withOpacity(0.1),
      spreadRadius: 2,
      blurRadius: 5,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> get buttonShadow => [
    BoxShadow(
      color: primaryColor.withOpacity(0.3),
      spreadRadius: 1,
      blurRadius: 8,
      offset: const Offset(0, 3),
    ),
  ];

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [successColor, Color(0xFF81C784)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Messages
  static const String errorGeneric = 'Something went wrong. Please try again.';
  static const String errorNetwork =
      'Network error. Please check your connection.';
  static const String successTaskAdded = 'Task added successfully!';
  static const String successTaskUpdated = 'Task updated successfully!';
  static const String successTaskDeleted = 'Task deleted successfully!';
  static const String confirmDelete =
      'Are you sure you want to delete this task?';

  // Validation
  static const String requiredField = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String passwordTooShort =
      'Password must be at least 6 characters';
  static const String passwordsDoNotMatch = 'Passwords do not match';
}

class AppStrings {
  // Home Screen
  static const String welcomeBack = 'Welcome back,';
  static const String weeklyTasks = 'Weekly Tasks';
  static const String todayTasks = 'Today Tasks';
  static const String noTasksToday = 'No tasks for today';
  static const String total = 'Total';
  static const String done = 'Done';
  static const String pending = 'Pending';

  // Add Task Screen
  static const String addingTask = 'Adding Task';
  static const String taskTitle = 'Task Title';
  static const String description = 'Description';
  static const String selectDate = 'Select Date In Calendar';
  static const String selectTime = 'Select time';
  static const String additionalFiles = 'Additional Files';
  static const String chooseCategory = 'Choose Category';
  static const String save = 'Save';
  static const String cancel = 'Cancel';

  // Categories Screen
  static const String categories = 'Categories';

  // More Screen
  static const String more = 'More';
  static const String profile = 'Profile';
  static const String myProfile = 'My Profile';
  static const String notifications = 'Notifications';
  static const String settings = 'Settings';
  static const String statistics = 'Statistics';
  static const String weeklyReport = 'Weekly Report';
  static const String productivityTrends = 'Productivity Trends';
  static const String achievements = 'Achievements';
  static const String support = 'Support';
  static const String helpCenter = 'Help Center';
  static const String sendFeedback = 'Send Feedback';
  static const String rateApp = 'Rate App';
}

class AppAssets {
  // Icons
  static const String iconAdd = 'assets/icons/add.png';
  static const String iconHome = 'assets/icons/home.png';
  static const String iconCategory = 'assets/icons/category.png';
  static const String iconMore = 'assets/icons/more.png';
  static const String iconCheck = 'assets/icons/check.png';
  static const String iconDelete = 'assets/icons/delete.png';
  static const String iconEdit = 'assets/icons/edit.png';

  // Images
  static const String imageEmpty = 'assets/images/empty.png';
  static const String imageError = 'assets/images/error.png';
  static const String imageSuccess = 'assets/images/success.png';
  static const String imageBackground = 'assets/images/background.png';

  // Animations
  static const String animationLoading = 'assets/animations/loading.json';
  static const String animationSuccess = 'assets/animations/success.json';
  static const String animationError = 'assets/animations/error.json';
}
