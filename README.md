# ASP.NET Web Forms Kontrolleri – Ders Projeleri

ASP.NET Web Forms (.NET Framework 4.7.2) sunucu kontrollerini **uygulamalı** öğreten 5 mini proje.
Tüm projeler tek bir web uygulaması (`AspKontrolleri`) içinde, ortak bir Master Page ile birleştirildi.

## 📂 Projeler

| # | Proje | Sayfa | Öğretilen Kontroller / Konular |
|---|-------|-------|--------------------------------|
| 1 | 🧮 **Hesap Makinesi** | `HesapMakinesi.aspx` | `TextBox`, `DropDownList`, `Button`, `Label`, `ListBox`, ViewState ile işlem geçmişi |
| 2 | 📝 **Üye Kayıt Formu** | `KayitFormu.aspx` | `RequiredFieldValidator`, `RegularExpressionValidator`, `CompareValidator`, `RangeValidator`, `CustomValidator`, `ValidationSummary`, `Calendar`, `RadioButtonList`, `CheckBoxList`, `Panel` |
| 3 | ✅ **Yapılacaklar Listesi** | `YapilacaklarListesi.aspx` | `GridView`, `BoundField`, `TemplateField`, `ButtonField`, `RowCommand`, `RowDataBound`, `DataKeyNames`, `ValidationGroup`, Session |
| 4 | 🛒 **Ürün Kataloğu & Sepet** | `UrunKatalogu.aspx` | `Repeater`, `ItemCommand`, `LinkButton`, `AutoPostBack`, `Panel.DefaultButton`, LINQ ile filtreleme/arama, Session tabanlı sepet |
| 5 | 🎯 **Quiz Uygulaması** | `QuizUygulamasi.aspx` | `MultiView` / `View`, dinamik `RadioButtonList`, ViewState ile durum, sonuç tablosu üretimi |

Ortak yapı: `Site.Master` (Master Page), `Content/Site.css` (responsive tasarım), `Models/` (veri sınıfları).

## 🚀 Çalıştırma

1. `AspKontrolleri.sln` dosyasını **Visual Studio 2019/2022** ile açın.
2. NuGet paketleri otomatik geri yüklenir (gerekirse *Restore NuGet Packages*).
3. `F5` ile IIS Express üzerinde çalıştırın; açılış sayfası `Default.aspx`'tir.

## 📁 Klasör Yapısı

```
AspKontrolleri/
├── Site.Master              # Ortak şablon (menü + alt bilgi)
├── Default.aspx             # Proje seçim ekranı
├── HesapMakinesi.aspx       # Proje 1
├── KayitFormu.aspx          # Proje 2
├── YapilacaklarListesi.aspx # Proje 3
├── UrunKatalogu.aspx        # Proje 4
├── QuizUygulamasi.aspx      # Proje 5
├── Models/                  # Gorev, Urun, SepetSatiri, Soru
└── Content/Site.css
```

## 💡 Öne Çıkan İyi Uygulamalar

- `if (!IsPostBack)` ile verinin yalnızca ilk yüklemede bağlanması
- Sunucu tarafında `Page.IsValid` kontrolü (istemci doğrulaması atlatılabilir)
- Kullanıcı girdilerinin `Server.HtmlEncode` / `<%#: %>` ile encode edilmesi (XSS koruması)
- Bağımsız formlar için `ValidationGroup` kullanımı
- `tr-TR` kültürü ile para (₺) ve tarih biçimlendirme
