// lib/screens/add_task_screen.dart
import 'package:flutter/material.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Adding Task',
          style: TextStyle(
            color: Color(0xFF2E7D32),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Task Title
            const Text(
              'Task Title',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 5),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                '(Not Required)',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ),

            const SizedBox(height: 20),

            // Description
            const Text(
              'Description',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 5),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                '(Not Required)',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ),

            const SizedBox(height: 20),

            // Select Date In Calendar
            const Text(
              'Select Date In Calendar',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 5),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Select date',
                    style: TextStyle(color: Colors.grey),
                  ),
                  Icon(Icons.calendar_today, color: Colors.grey[400], size: 20),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Additional Files
            const Text(
              'Additional Files',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 5),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Add files', style: TextStyle(color: Colors.grey)),
                  Icon(Icons.attach_file, color: Colors.grey[400], size: 20),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Choose Category
            const Text(
              'Choose Category',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 15),

            // Category buttons grid
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildCategoryButton('Healthy', isSelected: true),
                _buildCategoryButton('Design'),
                _buildCategoryButton('Job'),
                _buildCategoryButton('Education'),
                _buildCategoryButton('Sport'),
                _buildCategoryButton('More'),
              ],
            ),

            const SizedBox(height: 30),

            // Confirm Adding Button
            Center(
              child: Container(
                width: 200,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50), // Verde medio
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Center(
                  child: Text(
                    'Confirm Adding',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryButton(String text, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF4CAF50) // Verde medio cuando está seleccionado
            : const Color(0xFFE8F5E8), // Verde claro cuando no
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: isSelected
              ? const Color(0xFF4CAF50)
              : const Color(0xFF81C784), // Verde claro para borde
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF2E7D32),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
