# 🌸 WhatFlower - İlk Makine Öğrenmesi iOS Uygulamam

En son iOS projemi paylaşmaktan heyecan duyuyorum: **WhatFlower** - makine öğrenmesi ile çalışan bir çiçek tanıma uygulaması! Makine öğrenmesi konusunda nispeten yeni biri olarak, bu proje benim için inanılmaz bir öğrenme yolculuğu oldu.

## 🎯 Ne Yapıyor?

WhatFlower, **Core ML** ve **Vision Framework** kullanarak fotoğraflardan çiçekleri tanıyan bir iOS uygulaması. Sadece bir çiçeğin fotoğrafını çekin, uygulama şunları yapacak:
1. **Çiçeği tanımlar** - önceden eğitilmiş bir makine öğrenmesi modeli kullanarak
2. **Detaylı bilgi getirir** - Wikipedia'dan tanımlanan çiçek hakkında
3. **Güzel görseller ve açıklamalar gösterir** - daha fazla öğrenmenize yardımcı olmak için

## 🛠️ Kullanılan Teknolojiler ve Framework'ler

### Temel Teknolojiler:
- **Core ML**: Apple'ın cihaz içi çıkarım için makine öğrenmesi framework'ü
- **Vision Framework**: Görüntü işleme ve sınıflandırma için
- **FlowerClassifier.mlmodel**: Çiçek tanıma için önceden eğitilmiş Core ML modeli

### Destekleyici Kütüphaneler:
- **Alamofire**: API çağrıları için zarif HTTP ağ kütüphanesi (Wikipedia API)
- **SwiftyJSON**: Basitleştirilmiş JSON ayrıştırma
- **SDWebImage**: Asenkron görsel indirme ve önbellekleme

### iOS Native:
- **UIImagePickerController**: Fotoğraf çekmek için kamera entegrasyonu
- **UIKit**: Kullanıcı arayüzü bileşenleri

## 🔍 Nasıl Çalışıyor?

1. **Görüntü Yakalama**: Kullanıcı cihaz kamerası ile fotoğraf çeker
2. **Görüntü İşleme**: Görüntü Vision framework uyumluluğu için `CIImage`'e dönüştürülür
3. **ML Sınıflandırma**: Vision framework, çiçeği sınıflandırmak için Core ML modelini kullanır
4. **API Entegrasyonu**: Tanımlama yapıldıktan sonra, uygulama Wikipedia'nın API'sini sorgular:
   - Detaylı açıklama (extract)
   - Yüksek kaliteli küçük resim görseli
5. **UI Güncelleme**: Sonuçlar çiçek adı, açıklama ve görsel ile gösterilir

## 💡 Önemli Öğrenme Noktaları

Makine öğrenmesi konusunda yeni biri olarak, bu proje bana şunları öğretti:

- **Cihaz İçi ML**: Core ML'in çıkarım için internet bağlantısı olmadan iOS cihazlarında doğrudan makine öğrenmesini nasıl mümkün kıldığını anlamak
- **Vision Framework Entegrasyonu**: Core ML modellerini görüntü sınıflandırma görevleri için Vision ile nasıl birleştireceğini öğrenmek
- **API Entegrasyonu**: ML tahminlerini harici veri kaynakları (Wikipedia) ile birleştirerek daha zengin bir kullanıcı deneyimi oluşturmak
- **Hata Yönetimi**: ML tahminlerinde ve ağ isteklerinde kenar durumlarını yönetmek
- **Asenkron İşlemler**: UI güncellemeleri için DispatchQueue ile asenkron görevleri doğru şekilde ele almak

## 🚀 Zorluklar ve Çözümler

- **Model Entegrasyonu**: Core ML modelini doğru şekilde entegre etmeyi ve potansiyel yükleme hatalarını yönetmeyi öğrenmek
- **API Yanıt Ayrıştırma**: SwiftyJSON kullanarak Wikipedia'nın karmaşık JSON yapısı ile çalışmak
- **Görsel Yükleme**: SDWebImage ile verimli görsel yükleme ve önbellekleme uygulama
- **UI Threading**: Tüm UI güncellemelerinin ana thread'de gerçekleşmesini sağlamak

## 📱 Gelecek İyileştirmeler

Düşündüğüm potansiyel iyileştirmeler:
- Fotoğraf kütüphanesi seçimi desteği (sadece kamera değil)
- Tahminler için güven skorları gösterimi
- Önbelleklenmiş çiçek bilgileri ile çevrimdışı mod
- Wikipedia içeriği için çoklu dil desteği
- Çiçek bakım ipuçları ve ek kaynaklar

## 🎓 Sonuç

Bu proje, iOS geliştirmede makine öğrenmesine harika bir giriş oldu. Apple'ın framework'leri ile ML'in ne kadar erişilebilir hale geldiği inanılmaz - akıllı uygulamalar oluşturmak için veri bilimci olmanıza gerek yok!

Daha fazla ML konseptini keşfetmeyi ve daha da sofistike uygulamalar oluşturmayı dört gözle bekliyorum. Eğer siz de ML veya iOS geliştirme öğreniyorsanız, bağlantı kurmak ve deneyimlerimizi paylaşmak isterim!

---

**Teknoloji Yığını**: Swift, Core ML, Vision Framework, Alamofire, SwiftyJSON, SDWebImage
**Platform**: iOS 13.0+

#iOSGeliştirme #MakineÖğrenmesi #CoreML #Swift #MobilGeliştirme #UygulamaGeliştirme #TeknolojiYolculuğu #ÖğrenmePaylaşımı

