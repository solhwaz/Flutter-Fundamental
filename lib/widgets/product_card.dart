// lib/widgets/product_card.dart
// Widget kartu produk yang ditampilkan dalam grid 2 kolom

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';

/// Widget kartu produk yang menampilkan gambar, nama, harga, dan diskon.
/// Menggunakan Column untuk menyusun elemen secara vertikal,
/// Row untuk menyusun info harga secara horizontal,
/// dan Image.network untuk menampilkan gambar produk dari URL.
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return // Column: menyusun gambar dan info produk secara vertikal
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Kontainer gambar produk dengan rasio 4:5
        AspectRatio(
          aspectRatio: 4 / 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Container(
              color: product.bgColor,
              child: // Image: menampilkan gambar produk dari URL (Network Image)
              Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                // Tampilkan placeholder saat gambar sedang dimuat
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.black26,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
                // Tampilkan icon jika gambar gagal dimuat
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: Colors.black26,
                      size: 36,
                    ),
                  );
                },
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        // Nama produk
        Text(
          product.name,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF1A1A1A),
            height: 1.3,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        const SizedBox(height: 5),

        // Row: menyusun harga, harga asli, dan badge diskon secara horizontal
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Harga setelah diskon
            Text(
              '\$${product.price % 1 == 0 ? product.price.toInt() : product.price}',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),

            const SizedBox(width: 6),

            // Harga asli (dicoret)
            Text(
              '\$${product.originalPrice.toInt()}',
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: const Color(0xFFAAAAAA),
                decoration: TextDecoration.lineThrough,
                decorationColor: const Color(0xFFAAAAAA),
              ),
            ),

            const SizedBox(width: 5),

            // Badge persentase diskon
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '${product.discountPercent}%',
                style: GoogleFonts.inter(
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF666666),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
