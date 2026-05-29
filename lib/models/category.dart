// lib/models/category.dart
// Model data untuk kategori produk di horizontal list

import 'package:flutter/material.dart';

/// Model yang merepresentasikan satu kategori produk
class Category {
  final String id;
  final String name;
  final IconData icon;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
  });
}

/// Data kategori statis yang ditampilkan pada horizontal ListView
final List<Category> dummyCategories = [
  Category(id: '1', name: 'Tshirt', icon: Icons.checkroom_outlined),
  Category(id: '2', name: 'Shoes', icon: Icons.directions_walk_outlined),
  Category(id: '3', name: 'Bag', icon: Icons.shopping_bag_outlined),
  Category(id: '4', name: 'Dress', icon: Icons.dry_cleaning_outlined),
  Category(id: '5', name: 'Watch', icon: Icons.watch_outlined),
  Category(id: '6', name: 'Hat', icon: Icons.emoji_events_outlined),
  Category(id: '7', name: 'Pants', icon: Icons.format_align_center_outlined),
];
