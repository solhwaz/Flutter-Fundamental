// lib/screens/product_catalog_screen.dart
// Screen utama yang menampilkan UI katalog produk secara lengkap

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../widgets/category_item.dart';
import '../widgets/product_card.dart';

/// Screen utama Katalog Produk.
/// Mengimplementasikan empat widget wajib:
/// - Column: menyusun elemen layar secara vertikal
/// - Row: menyusun elemen header & harga secara horizontal
/// - ListView: untuk scroll kategori (horizontal) dan produk (vertikal)
/// - Image: menampilkan gambar produk via Image.network
class ProductCatalogScreen extends StatefulWidget {
  const ProductCatalogScreen({super.key});

  @override
  State<ProductCatalogScreen> createState() => _ProductCatalogScreenState();
}

class _ProductCatalogScreenState extends State<ProductCatalogScreen> {
  // Indeks kategori yang sedang aktif/dipilih
  int _selectedCategoryIndex = 1; // Default: Shoes (sesuai desain referensi)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Menggunakan ListView vertikal sebagai root scroll container
      // agar seluruh halaman dapat di-scroll dari atas ke bawah
      body: SafeArea(
        child: ListView(
          // ====================================================
          // WIDGET WAJIB #3: ListView (scroll vertikal - utama)
          // Digunakan sebagai container scroll untuk seluruh halaman
          // ====================================================
          physics: const BouncingScrollPhysics(),
          children: [
            // ─────────────────────────────────────────────────
            // BAGIAN 1: AppBar / Top Navigation
            // ─────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: // Row: menyusun tombol back, judul, dan menu secara horizontal
              Row(
                // ====================================================
                // WIDGET WAJIB #2: Row (untuk navigasi atas)
                // ====================================================
                children: [
                  // Tombol Back (sesuai desain, tapi per instruksi tidak wajib fungsional)
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_back, size: 22),
                    style: IconButton.styleFrom(
                      foregroundColor: Colors.black87,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  // Judul "Products" — per instruksi, boleh di kiri
                  Expanded(
                    child: Text(
                      'Products',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  // Tombol menu 3 titik (sesuai desain, per instruksi tidak wajib)
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_vert, size: 22),
                    style: IconButton.styleFrom(
                      foregroundColor: Colors.black87,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),

            // ─────────────────────────────────────────────────
            // BAGIAN 2: Search Bar
            // ─────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TextField(
                  style: GoogleFonts.inter(fontSize: 13, color: Colors.black87),
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    hintStyle: GoogleFonts.inter(
                      fontSize: 13,
                      color: const Color(0xFFAAAAAA),
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFFAAAAAA),
                      size: 20,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),

            // ─────────────────────────────────────────────────
            // BAGIAN 3: Kategori — Horizontal ListView
            // ─────────────────────────────────────────────────
            SizedBox(
              height: 96,
              child: ListView.separated(
                // ====================================================
                // WIDGET WAJIB #3: ListView (scroll HORIZONTAL)
                // Digunakan untuk daftar kategori yang dapat di-scroll
                // secara horizontal ke kanan
                // ====================================================
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: dummyCategories.length,
                separatorBuilder: (context, index) => const SizedBox(width: 20),
                itemBuilder: (context, index) {
                  return CategoryItem(
                    category: dummyCategories[index],
                    isSelected: _selectedCategoryIndex == index,
                    onTap: () {
                      setState(() {
                        _selectedCategoryIndex = index;
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // ─────────────────────────────────────────────────
            // BAGIAN 4: Filter Bar — jumlah produk & toggle view
            // ─────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                // Row: menyusun info produk dan tombol toggle secara horizontal
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Info jumlah produk
                  Column(
                    // Column: menyusun judul dan subtitle secara vertikal
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '967 Products',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Based on your filter',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFFAAAAAA),
                        ),
                      ),
                    ],
                  ),
                  // Toggle tombol List / Grid view
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        // Tombol List View
                        ViewToggleButton(
                          icon: Icons.format_list_bulleted,
                          isActive: false,
                          onTap: () {},
                        ),
                        const SizedBox(width: 2),
                        // Tombol Grid View (aktif sesuai desain)
                        ViewToggleButton(
                          icon: Icons.grid_view_rounded,
                          isActive: true,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ─────────────────────────────────────────────────
            // BAGIAN 5: Grid Produk 2 Kolom
            // ─────────────────────────────────────────────────
            // Menggunakan GridView.builder sebagai pengganti ListView
            // untuk layout 2 kolom. Namun agar dapat di-scroll bersama
            // konten di atasnya, GridView dinonaktifkan scroll-nya
            // dan dibungkus dalam container dengan tinggi tetap.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                // GridView dengan physics NeverScrollableScrollPhysics
                // agar scroll dihandle oleh ListView induk (scroll vertikal)
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 24,
                  childAspectRatio: 0.58,
                ),
                itemCount: dummyProducts.length,
                itemBuilder: (context, index) {
                  return ProductCard(product: dummyProducts[index]);
                },
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

/// Widget kecil untuk tombol toggle tampilan (List / Grid)
class ViewToggleButton extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const ViewToggleButton({
    super.key,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.07),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          size: 18,
          color: isActive ? Colors.black : const Color(0xFFAAAAAA),
        ),
      ),
    );
  }
}
