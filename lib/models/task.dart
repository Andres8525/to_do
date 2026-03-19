// CORRECCIÓN: Importar los paquetes necesarios
import 'package:flutter/material.dart'; // Para TimeOfDay
import 'package:intl/intl.dart'; // Para formateo de fechas (opcional)

class Task {
  final int? id;
  final String title;
  final String? description;
  final String category;
  final DateTime date;
  final TimeOfDay? time; // Ahora TimeOfDay está definido
  final bool completed;
  final String? fileUrl;
  final DateTime? createdAt;

  Task({
    this.id,
    required this.title,
    this.description,
    required this.category,
    required this.date,
    this.time,
    this.completed = false,
    this.fileUrl,
    this.createdAt,
  });

  // Convertir desde JSON/Map (para datos de Supabase)
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      category: map['category'],
      date: DateTime.parse(map['date']),
      time: map['time'] != null
          ? _parseTimeOfDay(map['time']) // Usar función auxiliar
          : null,
      completed: map['completed'] ?? false,
      fileUrl: map['file_url'],
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'])
          : null,
    );
  }

  // Convertir a JSON/Map (para guardar en Supabase)
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'category': category,
      'date': DateFormat('yyyy-MM-dd').format(date), // Usar intl para formatear
      'time': time != null
          ? '${time!.hour.toString().padLeft(2, '0')}:${time!.minute.toString().padLeft(2, '0')}'
          : null,
      'completed': completed,
      'file_url': fileUrl,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  // Función auxiliar para parsear TimeOfDay desde string
  static TimeOfDay? _parseTimeOfDay(String? timeString) {
    if (timeString == null) return null;
    try {
      final parts = timeString.split(':');
      if (parts.length >= 2) {
        return TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      }
    } catch (e) {
      print('Error parsing time: $e');
    }
    return null;
  }

  // Método para obtener representación en string de la hora
  String get formattedTime {
    if (time == null) return '';
    final now = DateTime.now();
    final dateTime = DateTime(
      now.year,
      now.month,
      now.day,
      time!.hour,
      time!.minute,
    );
    return DateFormat.jm().format(dateTime); // Ej: "8:30 AM"
  }

  // Método para obtener fecha formateada
  String get formattedDate {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  // Verificar si la tarea es de hoy
  bool get isToday {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  // Verificar si la tarea está vencida (no completada y fecha pasada)
  bool get isOverdue {
    if (completed) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDate = DateTime(date.year, date.month, date.day);
    return taskDate.isBefore(today);
  }

  // Copiar tarea con modificaciones
  Task copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    DateTime? date,
    TimeOfDay? time,
    bool? completed,
    String? fileUrl,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      date: date ?? this.date,
      time: time ?? this.time,
      completed: completed ?? this.completed,
      fileUrl: fileUrl ?? this.fileUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
