// lib/models/product.dart
// Model data untuk setiap produk di katalog

import 'package:flutter/material.dart';

/// Model yang merepresentasikan satu produk dalam katalog
class Product {
  final String id;
  final String name;
  final double price;
  final double originalPrice;
  final int discountPercent;
  final String imageUrl;
  final Color bgColor;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.discountPercent,
    required this.imageUrl,
    required this.bgColor,
  });
}

/// Data produk statis yang digunakan sebagai dummy data katalog
final List<Product> dummyProducts = [
  Product(
    id: '1',
    name: 'Mint Leather Sneakers',
    price: 212.5,
    originalPrice: 250,
    discountPercent: 15,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCAiQ4QF28E4ADppmaEonK_y05mjlTy4voPF1l-UzbcLMTXIgORanhSGlHidsbCqApBfWn-essHw0VnI6Yl_Rhb6OQbmhi9nLLs4-TwNjg2w5H-m4sDEQJI-qqPho4HPus_FaZRr9O9xKqIVieKIZY9BYhm2I0HdCRmP2oR6pBi4LnhTTUJSIS2Jil2-0GCONyJjvO1kqtnyC1xUhs_OlFUDcWOiyw3ETt-CqgfJHKu2aTQ5_uwP67gcP9TPIvccV3OLin2QokwrJOR',
    bgColor: Color(0xFFF1F7F4),
  ),
  Product(
    id: '2',
    name: 'Classic White Sneakers',
    price: 180.0,
    originalPrice: 200,
    discountPercent: 10,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCpW8h75xaJdfBFpwaxO7iF_wS7k9yPgEn1b7CV-YtCoZ-djbBTKmIWzj-0tfeduPKq5sMf9U2ikQx5782nZ4yINPpLneSYxhYev5PRIXU1eNUAJMZKdWwyxiuwvbdLUOjbz9qAwh0EysFa_rgZGgF3Wy88uQL4mSgawNNjuXC-HbPmtuLH5jERqmFaelfhQK8otchjlSGnkUz6RRYTtDj3NB6cxnotjuH-I0mSIuWu_6deO6mGwq7VHBye8xnO5uPPdqb9kkh7MG3K',
    bgColor: Color(0xFFF9F1F1),
  ),
  Product(
    id: '3',
    name: 'Dark Wash Denim Jacket',
    price: 212.5,
    originalPrice: 250,
    discountPercent: 15,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBcKwzxfFhqv_MKwP3M0W-KbYh3ctsbEoel5SN3bVBtgcoFx-0ligrhgDhzu9idBI3CxSZ3u5keLVMZUZQj5qoHau_dEe3c8SqRbmYNrpOvIigMIWX5q2k2VvMNZ5YJqYkae7vQ9a9XJgq66Hx5dXddkmHNdROLOGXYp3KBmD9P5RhO12PVZAFcqMkDoPiVcgS3lW5YLS0Rl5CSGIBO7-j4UKPkc2TOzIBsmIV4k99qQPrfIvItJw_qhej1nrQWniNANQHLKuqNIkSW',
    bgColor: Color(0xFFF5F5F5),
  ),
  Product(
    id: '4',
    name: 'Urban Sport Watch',
    price: 180.0,
    originalPrice: 200,
    discountPercent: 10,
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAtNwQSRRhK0dEFYsx6YNWu5ZanIGfLP29XLOYF3NhOzqGP6TTC7RAitbKlJRlYEEhb9bCOcAMMh1qDdN-fvtr_WhQppejWPV2SSMt3u-ieQTF_lTSyO39H1dCT2ax47hG1jYn14jLaI-q5uzPyfjwVWobGKr8jHpzGrrFXV-Ju4gZBm6Z1nPJtcsEkr7goAd4FvuGMdylfJ0yeCEkW3WiI9ae0q3DfI25hVf7lfAWGEQFsvncI7hWLIXE9wkP8YBKCJDHVIcJb4Dj8',
    bgColor: Color(0xFFF5F5F5),
  ),
  Product(
    id: '5',
    name: 'Beige Canvas Tote',
    price: 89.0,
    originalPrice: 110,
    discountPercent: 19,
    imageUrl:
        'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&q=80',
    bgColor: Color(0xFFFAF6F0),
  ),
  Product(
    id: '6',
    name: 'Linen Summer Dress',
    price: 145.0,
    originalPrice: 180,
    discountPercent: 19,
    imageUrl:
        'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400&q=80',
    bgColor: Color(0xFFF9F4F1),
  ),
  Product(
    id: '7',
    name: 'Slim Fit Chino Pants',
    price: 78.0,
    originalPrice: 95,
    discountPercent: 18,
    imageUrl:
        'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?w=400&q=80',
    bgColor: Color(0xFFF3F5F7),
  ),
  Product(
    id: '8',
    name: 'Leather Crossbody Bag',
    price: 220.0,
    originalPrice: 275,
    discountPercent: 20,
    imageUrl:
        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400&q=80',
    bgColor: Color(0xFFF7F3EE),
  ),
];
