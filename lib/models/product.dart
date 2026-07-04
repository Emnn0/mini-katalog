// Uygulamadaki her ürünü temsil eden model sınıfı
class Product {
  final String name;
  final double price;
  final String category;
  final String description;
  final String image; // görsel URL'si (ağdan)

  const Product({
    required this.name,
    required this.price,
    required this.category,
    required this.description,
    required this.image,
  });

  // JSON'dan Product'a çevirme (yönergedeki fromJson mantığı)
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
    );
  }
}

// Örnek ürün verisi (simülasyon — yönerge "gerçek altyapı gerekmez" diyor)
const List<Product> ornekUrunler = [
  Product(
    name: "Kablosuz Kulaklık",
    price: 1299.90,
    category: "Elektronik",
    description:
        "Aktif gürültü engelleme özellikli, 30 saat pil ömürlü kablosuz kulaklık.",
    image: "https://picsum.photos/id/3/400/400",
  ),
  Product(
    name: "Akıllı Saat",
    price: 2499.00,
    category: "Elektronik",
    description:
        "Kalp ritmi ve uyku takibi yapan, suya dayanıklı akıllı saat.",
    image: "https://picsum.photos/id/48/400/400",
  ),
  Product(
    name: "Sırt Çantası",
    price: 799.50,
    category: "Aksesuar",
    description:
        "Laptop bölmeli, su geçirmez, günlük kullanıma uygun sırt çantası.",
    image: "https://picsum.photos/id/21/400/400",
  ),
  Product(
    name: "Spor Ayakkabı",
    price: 1899.00,
    category: "Giyim",
    description: "Hafif ve esnek tabanlı, günlük ve spor kullanıma uygun ayakkabı.",
    image: "https://picsum.photos/id/103/400/400",
  ),
  Product(
    name: "Kahve Makinesi",
    price: 3299.00,
    category: "Ev",
    description: "Tek tuşla espresso hazırlayan kompakt kahve makinesi.",
    image: "https://picsum.photos/id/225/400/400",
  ),
  Product(
    name: "Masa Lambası",
    price: 549.90,
    category: "Ev",
    description: "Ayarlanabilir parlaklık seviyeli, göz yormayan LED masa lambası.",
    image: "https://picsum.photos/id/180/400/400",
  ),
];