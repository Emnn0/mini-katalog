import 'package:flutter/material.dart';
import 'models/product.dart';
import 'widgets/product_card.dart';
import 'screens/detail_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFEEF0F4),
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B2A4A)),
      ),
      home: const _PhoneFrame(child: HomeScreen()),
    );
  }
}

// Web'de uygulamayı telefon genişliğinde, ortada gösterir
class _PhoneFrame extends StatelessWidget {
  final Widget child;
  const _PhoneFrame({required this.child});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFD5D8E0),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SizedBox(
            width: 412,   // tipik telefon genişliği
            height: 892,  // tipik telefon yüksekliği
            child: child,
          ),
        ),
      ),
    );
  }
}
  


// ANA SAYFA — ürün listesi (GridView)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B2A4A),
        title: const Text(
          'Mini Katalog',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: ornekUrunler.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,      // iki sütun
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72, // kart en-boy oranı
          ),
          itemBuilder: (context, index) {
            final urun = ornekUrunler[index];
            return ProductCard(
              product: urun,
              onTap: () {
                // Detay sayfasına GİT + ürünü Route Arguments ile taşı
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(product: urun),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}