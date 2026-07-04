# Mini Katalog

Flutter ile geliştirilmiş basit bir ürün katalog uygulaması. Ürünler bir ızgara (GridView) halinde listelenir; bir ürüne dokunulduğunda detay sayfası açılır ve "Sepete Ekle" ile basit bir sepet sayacı güncellenir.

## Özellikler
- Ana sayfa: GridView ile kart tabanlı ürün listesi
- Ürün detay sayfası: görsel, kategori, fiyat ve açıklama
- Sayfa geçişleri: Navigator ile ekranlar arası geçiş ve veri taşıma (Route Arguments)
- Basit state yönetimi: setState ile sepet adedi güncelleme
- JSON model yapısı (Product) ve düzenli klasör mimarisi (models / widgets / screens)
- Yeniden kullanılabilir (custom) ürün kartı widget'ı

## Kullanılan Teknolojiler
- Flutter 3.44.0
- Dart 3.12.0

## Çalıştırma Adımları
1. Projeyi klonlayın:
   `git clone https://github.com/Emnn0/mini-katalog.git`
2. Klasöre girin:
   `cd mini-katalog`
3. Bağımlılıkları yükleyin:
   `flutter pub get`
4. Uygulamayı çalıştırın:
   `flutter run`

## Geliştirici
Muhammed Emin Berberoğlu