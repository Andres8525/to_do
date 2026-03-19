import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:file_picker/file_picker.dart';
import '../models/task.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // Obtener todas las tareas
  Future<List<Task>> getTasks() async {
    try {
      final response = await _client
          .from('tasks')
          .select()
          .order('date', ascending: true);

      return (response as List).map((task) => Task.fromMap(task)).toList();
    } catch (e) {
      print('Error getting tasks: $e');
      return [];
    }
  }

  // Obtener tareas de hoy
  Future<List<Task>> getTodayTasks() async {
    try {
      final today = DateTime.now().toIso8601String().split('T').first;
      final response = await _client
          .from('tasks')
          .select()
          .eq('date', today)
          .order('time', ascending: true);

      return (response as List).map((task) => Task.fromMap(task)).toList();
    } catch (e) {
      print('Error getting today tasks: $e');
      return [];
    }
  }

  // Crear tarea
  Future<Task?> createTask(Task task) async {
    try {
      final response = await _client
          .from('tasks')
          .insert(task.toMap())
          .select()
          .single();

      return Task.fromMap(response);
    } catch (e) {
      print('Error creating task: $e');
      return null;
    }
  }

  // Actualizar tarea (completada)
  Future<bool> updateTask(int id, Map<String, dynamic> updates) async {
    try {
      await _client.from('tasks').update(updates).eq('id', id);
      return true;
    } catch (e) {
      print('Error updating task: $e');
      return false;
    }
  }

  // Eliminar tarea
  Future<bool> deleteTask(int id) async {
    try {
      await _client.from('tasks').delete().eq('id', id);
      return true;
    } catch (e) {
      print('Error deleting task: $e');
      return false;
    }
  }

  // Subir archivo a Storage
  Future<String?> uploadFile(File file, String fileName) async {
    try {
      final path = 'task_files/$fileName';
      await _client.storage.from('task-attachments').upload(path, file);

      return _client.storage.from('task-attachments').getPublicUrl(path);
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  // Seleccionar archivo
  Future<File?> pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles();
      if (result != null) {
        return File(result.files.single.path!);
      }
      return null;
    } catch (e) {
      print('Error picking file: $e');
      return null;
    }
  }
}
