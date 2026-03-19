// lib/screens/categories_screen.dart
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Categories',
          style: TextStyle(
            color: Color(0xFF2E7D32),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        children: [
          _buildCategoryCard('Healthy', Icons.favorite, isSelected: true),
          _buildCategoryCard('Design', Icons.design_services),
          _buildCategoryCard('Job', Icons.work),
          _buildCategoryCard('Education', Icons.school),
          _buildCategoryCard('Sport', Icons.sports_soccer),
          _buildCategoryCard('More', Icons.more_horiz),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
    String title,
    IconData icon, {
    bool isSelected = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF4CAF50) : const Color(0xFFE8F5E8),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isSelected ? const Color(0xFF4CAF50) : const Color(0xFF81C784),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 40,
            color: isSelected ? Colors.white : const Color(0xFF2E7D32),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF2E7D32),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
