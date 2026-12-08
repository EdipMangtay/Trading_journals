# LIQUIDITY EDGE — Masaüstü İşlem Günlüğü (Windows & macOS · v6.7.1)

**Edip Mangtay tarafından geliştirilmiştir.**

**Windows 10/11 (64-bit)** ve **macOS 14+ (Apple Silicon & Intel)** için geliştirilmiş profesyonel, %100 çevrimdışı (offline) işlem günlüğü, cihaz içi AI/ML analiz motoru ve deterministik kantitatif performans çalışma istasyonu.

---

## İndir — Doğrudan Kurulum Bağlantıları

### Windows (Windows 10 / 11 — 64-bit)

| Kurulum Paketi | Doğrudan İndirme Bağlantısı | Kurulum Şekli |
| --- | --- | --- |
| **Windows Kurulum Sihirbazı (Önerilen)** | [Liquidity-Edge-Windows-x64-Setup.exe İndir](https://github.com/EdipMangtay/Trading_journals/releases/download/v6.7.1/Liquidity-Edge-Windows-x64-Setup.exe) | Çift tıklayın; Masaüstü ve Başlat Menüsü kısayollarıyla hızlı kurulum yapar |
| **Windows Taşınabilir Paket (Portable)** | [Liquidity-Edge-Windows-x64-Portable.zip İndir](https://github.com/EdipMangtay/Trading_journals/releases/download/v6.7.1/Liquidity-Edge-Windows-x64-Portable.zip) | ZIP'i klasöre çıkarın ve `Liquidity Edge.exe` dosyasına çift tıklayarak kurulumsuz çalıştırın |

### macOS (macOS 14+ — Universal Apple Silicon & Intel)

| Kurulum Paketi | Doğrudan İndirme Bağlantısı | Kurulum Şekli |
| --- | --- | --- |
| **macOS DMG (Önerilen)** | [Liquidity-Edge-macOS-Universal.dmg İndir](https://github.com/EdipMangtay/Trading_journals/releases/download/v6.7.1/Liquidity-Edge-macOS-Universal.dmg) | Açın ve **Liquidity Edge.app** uygulamasını **Applications (Uygulamalar)** klasörüne sürükleyin |
| **macOS PKG Yükleyici** | [Liquidity-Edge-macOS-Universal.pkg İndir](https://github.com/EdipMangtay/Trading_journals/releases/download/v6.7.1/Liquidity-Edge-macOS-Universal.pkg) | Çift tıklayın ve standart Apple Kurulum Sihirbazı ile `/Applications` içine kurun |

Tüm kurulum dosyaları ve SHA-256 doğrulama özetleri için [GitHub Releases](https://github.com/EdipMangtay/Trading_journals/releases/latest) sayfasını kullanabilirsiniz.

---

### İlk Açılış Güvenlik Notu

- **Windows (SmartScreen):** İlk açılışta *"Windows bilgisayarınızı korudu"* ekranı çıkarsa **Ek bilgi (More info) → Yine de çalıştır (Run anyway)** seçeneğiyle güvenle başlatabilirsiniz.
- **macOS (Gatekeeper):** İlk açılışta güvenlik onayı isterse **Sistem Ayarları → Gizlilik ve Güvenlik → Yine de Aç** adımını kullanabilir veya Terminal'de şu komutu çalıştırabilirsiniz:
  ```bash
  xattr -cr "/Applications/Liquidity Edge.app"
  ```

Yeni kurulumlar tertemiz, boş bir günlükle açılır; hiçbir demo veri gerçek günlüğünüze karışmaz. Tüm verileriniz ve ekran görüntüleriniz yalnızca kendi bilgisayarınızda, %100 çevrimdışı olarak saklanır.

![Liquidity Edge Dashboard](https://github.com/EdipMangtay/Trading_journals/releases/download/v6.7.1/dashboard-preview.png)

---

## Öne Çıkan Özellikler

- **Apple M3 Pro / Apple Silicon Performans Motoru & Birleşik Modal Mimarisi (`v6.7.1`):** P-Core (Performans Çekirdeği) iş dağıtımı, Apple Accelerate NEON vektörel `vvexp` ve CSR bellek düzenli ML eğitimi (`2×–3,3×` daha hızlı), sıfır-ICU hızlı formatlayıcılar (`11×–18×` daha hızlı), birleştirilmiş ana pencere modal yöneticisi (`RootSheet` + `onDismiss` zinciri) ve her tuş vuruşunda anlık işleyen Türkçe/İngilizce canlı sayısal form girişleri.
- **Sıfır Gecikmeli Deterministik Kantitatif Motor (`v6.7.0+`):** Rastgelelik kaynaklı takılma ve tutarsızlıklar tamamen ortadan kaldırıldı; milisaniye altı (`< 0,2 ms`) çalışan **AI Karşı-Olgusal Sermaye Simülatörü**, **R-Çarpanı Dağılımı & Kuyruk Riski Profili (`VaR %95 / CVaR %95` & Asimetri)** ve **Risk Boyutlandırma & Bileşik Büyüme Sınırı (Quarter-Kelly Frontier)** eklendi. macOS ve Windows'ta önbellekli hesaplama, saf vektör grafikler ve boşta `%0,0` CPU tüketimi ile akıcı kullanım.
- **Kurumsal Terminal Grafikleri:** Yüksek zirve (high-watermark) tavan izi ve su altı drawdown gölgeli **Sermaye Eğrisi**, gölgeli Alfa Farkı bantlı **Karşı-Olgusal Sermaye Simülatörü**, 9 kademeli **R-Dağılım Histogramı**, **Prop %10 DD sınır çizgili Risk/Kelly Sınırı**, **OLS regresyon çizgili Dağılım Grafiği**, interaktif **Hareketli Beklenti** ve **%80 hedef bölgeli Aylık Disiplin** grafikleri.
- **Windows & macOS Birebir Deneyim:** Her iki işletim sisteminde aynı karanlık terminal arayüzü, yüksek DPI dizüstü ölçekleme uyumu, uyarlanabilir üst çubuk, akışkan KPI şeritleri, kısayollar (`Ctrl/⌘+K`, `Ctrl/⌘+N`) ve tam özellik seti.
- **Performans Masası:** İnteraktif sermaye eğrisi, süreç/disiplin rayı, canlı bakiye/seri telemetrisi ve özelleştirilebilir görünüm.
- **Özel Başabaş (`BE`) İzolasyonu:** Tek tıkla **Kazanç / Başabaş (BE) / Zarar** seçici; ayrı `BE Oranı` ve `BE Hariç Kazanma Oranı` takibi.
- **Cihaz İçi AI & Erken Uyarı Radarı (`Analizler`):** CUSUM/EWMA rejim kayması, disiplin bozulması, psikolojik tilt, Markov 5 ardışık kayıp olasılığı, öğrenilmiş L2/Bayes faktör sürücüleri ve gerçek işlemleriniz üzerinde **%100 Plan Uyumlu / AI Filtreli / Tavan Risk (-1R) / Kârlı Seans Odaklı** karşı-olgusal sermaye simülasyonu.
- **Strateji İstihbarat & Kuyruk Riski Laboratuvarı (`Strateji Analizi`):** Her strateji için AI notu (`S+`–`D`), Student t-Testi istatistiksel anlamlılık (`p < 0.05`), Wilson %95 güven bandı, son 5 işlem edge bozulması (decay) erken uyarısı, Quarter-Kelly risk önerisi, strateji bazlı R-Dağılımı / `VaR95` / `CVaR95` analizi ve teyit sinerji matrisi.
- **Risk & Dağılım Laboratuvarı (`Senaryo Analizi`):** Gerçek R-sıranız üzerinden `%0,25`–`%3,00` risk kademelerinde bileşik getiri, maksimum drawdown, Calmar oranı ve optimal Quarter-Kelly boyutlandırma sınırı.
- **Canlı Killzone & Çeyreklik Faz Asistanı:** macOS üst menü çubuğu ve Windows Sistem Tepsisi asistanıyla arka planda dahi canlı Killzone geri sayımı ve hızlı plan notu.
- **Çoklu Hesap & Prop Firm Risk Merkezi:** Personal, Evaluation ve Funded hesaplar; statik ve gün sonu (EOD) trailing drawdown, günlük kayıp limiti ve kural ihlali takibi.
- **Tek Tıkla Kurumsal PDF Karnesi:** Vektörel sermaye eğrisi, Disiplin Notu (`S+`–`D`), AI Rejim telemetrisi ve kural ihlali maliyetiyle A4 PDF rapor dışa aktarımı.
- **Tam Çevrimdışı Gizlilik:** Bulut yok, hesap zorunluluğu yok; CSV/JSON yedekleme ve otomatik yerel kurtarma kopyaları.

---

## Gizlilik Politikası & Destek (Privacy Policy & Support)

- **Veri Toplama Yok (%100 Çevrimdışı):** Liquidity Edge hiçbir kişisel veri, analitik, telemetri, konum veya kullanım bilgisi toplamaz, saklamaz ve üçüncü taraflarla paylaşmaz. Uygulama internet bağlantısı, bulut hesabı veya oturum açma gerektirmez; tüm işlem kayıtlarınız, notlarınız ve ekran görüntüleriniz yalnızca kendi cihazınızda yerel olarak saklanır.
- **Yasal Bilgilendirme:** Liquidity Edge yalnızca kişisel işlem günlüğü ve geçmiş veri analizi aracıdır; yatırım tavsiyesi, portföy yönetimi veya aracılık hizmeti sunmaz.
- **Privacy Policy (English):** Liquidity Edge operates 100% offline and collects zero personal data, analytics, tracking, or diagnostics. No account or cloud service is used; all journal records and screenshots remain strictly on the user's local device. Liquidity Edge is a personal trade journaling tool and does not provide financial or investment advice.
- **Destek / Support:** Destek ve geri bildirim için [GitHub Issues](https://github.com/EdipMangtay/Trading_journals/issues) sayfasını kullanabilirsiniz.

---

© 2026 Edip Mangtay — **Edip Mangtay tarafından geliştirilmiştir.**
