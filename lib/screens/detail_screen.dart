import 'package:flutter/material.dart';
import '../models/product.dart';

// ÜRÜN DETAY SAYFASI — ana sayfadan gelen ürünü gösterir
class DetailScreen extends StatefulWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int sepetAdedi = 0; // basit state — sepete eklenen adet

  @override
  Widget build(BuildContext context) {
    final urun = widget.product;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B2A4A),
        foregroundColor: Colors.white,
        title: Text(urun.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Büyük ürün görseli
            Image.network(
              urun.image,
              width: double.infinity,
              height: 260,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(
                height: 260,
                color: const Color(0xFFE8EAEF),
                child: const Center(
                  child: Icon(Icons.image_not_supported, size: 48, color: Colors.grey),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kategori etiketi
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0x1F16C172),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      urun.category,
                      style: const TextStyle(
                        color: Color(0xFF16C172),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Başlık
                  Text(
                    urun.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B2A4A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Fiyat
                  Text(
                    "${urun.price.toStringAsFixed(2)} ₺",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF16C172),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Açıklama
                  const Text(
                    "Ürün Açıklaması",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    urun.description,
                    style: const TextStyle(fontSize: 15, height: 1.5, color: Color(0xFF444444)),
                  ),
                  const SizedBox(height: 24),
                  // Sepet adedi (basit state göstergesi)
                  Text(
                    "Sepetteki adet: $sepetAdedi",
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  // Sepete Ekle butonu — setState ile state güncelleme
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF16C172),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          sepetAdedi++; // sepete ekle → state güncelle → ekran yenilenir
                        });
                      },
                      child: const Text(
                        "Sepete Ekle",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}