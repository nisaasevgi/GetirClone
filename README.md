# GetirClone 🛒

Getir'in market akışından ilham alarak SwiftUI ile geliştirdiğim bir iOS uygulaması.

Bu projeye bir tasarımı kopyalamak için değil, **gerçek bir uygulamanın arka planında neler döndüğünü öğrenmek** için başladım: Veri nereden geliyor, sepet farklı ekranlarda nasıl aynı kalıyor, stok bitince ne oluyor, bir şey ters gidince uygulama nasıl davranıyor?

>**Durum:** Geliştirme devam ediyor. Her aşamayı bitirdikçe bu sayfayı güncelliyorum.

## Ekran Görüntüleri

<p>
  <img src="Screenshots/home.jpg" width="250">
  <img src="Screenshots/cart.jpg" width="250">
  <img src="Screenshots/tracking.jpg" width="250">
</p>

## Gelişim: Önce / Sonra

İlk sürümden bu yana ana sayfa şöyle değişti:

<p>
  <img src="Screenshots/v1/home.png" width="250">
  <img src="Screenshots/home.jpg" width="250">
</p>

## Neler yapılabiliyor?

- [x] Kategorileri ızgara görünümünde listeleme
- [x] Bir kategoriye dokununca o kategorinin ürünlerini görme
- [x] Ürünü sepete ekleme (stoktan fazlası eklenemiyor)
- [x] Ürün kartında adet artırıp azaltma (`− 1 +`)
- [x] Sepet ekranı
- [x] Sipariş takibi (Hazırlanıyor → Yolda → Teslim edildi)
- [ ] Verinin "internetten geliyormuş gibi" yüklenmesi (async/await)
- [ ] Testler ve otomatik test kontrolü (CI)

## Kullandıklarım

| Konu | Seçim |
|---|---|
| Arayüz | SwiftUI |
| Mimari | MVVM |
| Ekranın güncellenmesi | `@Observable` |
| Veri | Yerel JSON dosyası (`Codable`) |
| Test | XCTest |

## Verdiğim kararlar ve nedenleri

**Modelleri `struct` olarak yazdım.**
Struct'lar kopyalanarak taşınıyor. Bu sayede bir ekran, başka bir ekranın kullandığı veriyi habersizce değiştiremiyor.

**Sepeti tek bir yerde tuttum.**
`CartStore` uygulama açılırken bir kez oluşturuluyor ve bütün ekranlarla paylaşılıyor. İçecekler'den su, Atıştırmalık'tan çikolata eklediğinde ikisi de aynı sepette duruyor. Her ekranın kendi sepeti olsaydı ekran değiştirince sepet boşalırdı.

**Sepetin kurallarını korumaya aldım.**
Sepetteki ürünleri dışarıdan herkes okuyabiliyor ama değiştirmenin tek yolu `add` ve `remove` fonksiyonları. Böylece hiçbir ekran stok kontrolünü atlayarak sepete ürün ekleyemiyor.

**Servisi ViewModel'e dışarıdan veriyorum.**
Bu sayede testlerde gerçek dosya yerine sahte bir servis verip hata durumlarını kolayca deneyebileceğim.

**Bildiğim bir eksik:**
Fiyatlar şimdilik `Double` türünde. `Double` bazı ondalıklı sayıları tam tutamadığı için para hesaplarında küçük hatalar çıkabilir. İlerleyen aşamada `Decimal` türüne geçireceğim.

## Çalıştırmak için

- Xcode 16 veya üstü
- iOS 17 veya üstü

Projeyi indirip Xcode'da `GetirClone.xcodeproj` dosyasını açman ve **⌘ + R** ile çalıştırman yeterli.
