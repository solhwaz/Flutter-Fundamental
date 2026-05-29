// lib/widgets/category_item.dart
// Widget item kategori yang digunakan dalam horizontal ListView

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/category.dart';

/// Widget yang merepresentasikan satu item kategori dalam horizontal scroll list.
/// Menggunakan Column untuk menyusun ikon dan teks secara vertikal.
class CategoryItem extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: // Column: menyusun ikon dan label secara vertikal
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Kotak ikon kategori
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : const Color(0xFFF8F8F8),
              borderRadius: BorderRadius.circular(18),
              border: isSelected
                  ? null
                  : Border.all(color: const Color(0xFFEEEEEE), width: 1),
            ),
            child: Icon(
              category.icon,
              size: 28,
              color: isSelected ? Colors.white : const Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 8),
          // Label nama kategori
          Text(
            category.name,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              color: isSelected ? Colors.black : const Color(0xFF888888),
            ),
          ),
        ],
      ),
    );
  }
}
