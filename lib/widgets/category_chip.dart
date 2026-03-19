import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  final String category;
  final bool isSelected;
  final VoidCallback? onTap;
  final bool showCount;
  final int? count;

  const CategoryChip({
    super.key,
    required this.category,
    this.isSelected = false,
    this.onTap,
    this.showCount = false,
    this.count,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? _getCategoryColor() : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? _getCategoryColor() : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getCategoryIcon(),
              size: 16,
              color: isSelected ? Colors.white : _getCategoryColor(),
            ),
            const SizedBox(width: 6),
            Text(
              category,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[800],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                fontSize: 14,
              ),
            ),
            if (showCount && count != null) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withOpacity(0.2)
                      : _getCategoryColor().withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    color: isSelected ? Colors.white : _getCategoryColor(),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor() {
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
      case 'more':
        return Colors.grey;
      default:
        return const Color(0xFF6C63FF);
    }
  }

  IconData _getCategoryIcon() {
    switch (category.toLowerCase()) {
      case 'healthy':
        return Icons.favorite_outline;
      case 'design':
        return Icons.design_services_outlined;
      case 'job':
        return Icons.work_outline;
      case 'education':
        return Icons.school_outlined;
      case 'sport':
        return Icons.sports_soccer_outlined;
      case 'more':
        return Icons.more_horiz;
      default:
        return Icons.category_outlined;
    }
  }
}
