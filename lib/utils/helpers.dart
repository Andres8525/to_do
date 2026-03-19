import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Helpers {
  // Formatear fecha
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  // Formatear hora
  static String formatTimeOfDay(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat.jm().format(dt);
  }

  // Obtener día de la semana
  static String getDayOfWeek(DateTime date) {
    return DateFormat('EEEE').format(date);
  }

  // Verificar si es hoy
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  // Verificar si es esta semana
  static bool isThisWeek(DateTime date) {
    final now = DateTime.now();
    final firstDayOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final lastDayOfWeek = firstDayOfWeek.add(const Duration(days: 6));
    return date.isAfter(firstDayOfWeek.subtract(const Duration(days: 1))) &&
        date.isBefore(lastDayOfWeek.add(const Duration(days: 1)));
  }

  // Mostrar snackbar
  static void showSnackBar(
    BuildContext context,
    String message, {
    bool isError = false,
    Duration duration = const Duration(seconds: 3),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  // Mostrar diálogo de confirmación
  static Future<bool> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text(confirmText),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  // Validar email
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Truncar texto
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // Obtener color de categoría
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'healthy':
        return Colors.green;
      case 'design':
        return Colors.purple;
      case 'job':
        return Colors.blue;
      case 'education':
        return Colors.orange;
      case 'sport':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // Obtener icono de categoría
  static IconData getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'healthy':
        return Icons.favorite;
      case 'design':
        return Icons.design_services;
      case 'job':
        return Icons.work;
      case 'education':
        return Icons.school;
      case 'sport':
        return Icons.sports_soccer;
      default:
        return Icons.category;
    }
  }
}
