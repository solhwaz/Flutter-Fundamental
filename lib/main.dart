// lib/main.dart
// Entry point aplikasi Flutter - Product Catalog UI

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/product_catalog_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Paksa orientasi portrait agar tampilan sesuai desain mobile
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  // Ubah warna status bar menjadi transparan agar tampak bersih
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const ProductCatalogApp());
}

/// Root widget aplikasi dengan tema minimalis sesuai desain referensi
class ProductCatalogApp extends StatelessWidget {
  const ProductCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Catalog',
      debugShowCheckedModeBanner: false,
      // Tema global menggunakan font Inter dan warna putih minimalis
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.black,
          brightness: Brightness.light,
        ),
        // Gunakan Inter sebagai font default seluruh aplikasi
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        useMaterial3: true,
      ),
      // Halaman utama katalog produk
      home: const ProductCatalogScreen(),
    );
  }
}
