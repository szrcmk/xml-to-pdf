# XML to PDF Converter

XML dosyalarını PDF formatına dönüştüren PHP uygulaması. Özellikle UBL (Universal Business Language) fatura formatındaki XML dosyaları için tasarlanmıştır. XSLT şablonları ile özel tasarımlar oluşturabilirsiniz.

## ✨ Özellikler

- ✅ **Toplu XML dönüştürme** - `xml/` klasöründeki tüm XML dosyalarını otomatik olarak PDF'e dönüştürür
- ✅ **XSLT desteği** - Özel XSLT şablonları ile profesyonel fatura tasarımları
- ✅ **Otomatik XSLT seçimi** - Dosya adına göre otomatik şablon seçimi (örn: `1-` ile başlayanlar için `earsiv.xslt` `2-` ile başlayanlar için `efatura.xslt`)
- ✅ **XML silme seçeneği** - Başarılı dönüşümden sonra XML dosyalarını otomatik silme
- ✅ **Detaylı loglama** - Günlük log dosyaları ile işlem takibi
- ✅ **Hata yönetimi** - Kapsamlı hata yakalama ve raporlama
- ✅ **Tarayıcı benzeri render** - wkhtmltopdf ile tam CSS desteği (position:absolute, float, vb.)

## 📋 Gereksinimler

- **PHP** >= 7.4
- **Composer**
- **PHP XSL extension** (XSLT kullanımı için)
- **wkhtmltopdf** binary (PDF oluşturma için)

## 🚀 Kurulum

### 1. Projeyi İndirin

```bash
git clone https://github.com/szrcmk/xml-to-pdf.git
cd xml-to-pdf
```

### 2. Composer Bağımlılıklarını Yükleyin

```bash
composer install
```

### 3. wkhtmltopdf Kurulumu

**Windows:**
1. [wkhtmltopdf indirme sayfasından](https://wkhtmltopdf.org/downloads.html) Windows installer'ı indirin
2. Installer'ı çalıştırın (varsayılan yol: `C:\Program Files\wkhtmltopdf\bin\wkhtmltopdf.exe`)
3. Binary PATH'te ise otomatik bulunur

**Debian/Ubuntu:**
```bash
sudo apt-get update
sudo apt-get install wkhtmltopdf
```

**CentOS/RHEL:**
```bash
sudo yum install wkhtmltopdf
```

### 4. PHP XSL Extension

**Debian/Ubuntu:**
```bash
sudo apt-get install php-xsl
```

**Windows:**
`php.ini` dosyasında `extension=xsl` satırını aktif edin.

### 5. Klasör Yapısı

Aşağıdaki klasörler otomatik olarak oluşturulur (gerekirse manuel oluşturabilirsiniz):

```
xml-to-pdf/
├── xml/          # XML dosyalarını buraya koyun
├── pdf/          # PDF çıktıları buraya kaydedilir
├── logs/         # Log dosyaları buraya kaydedilir
└── templates/    # XSLT şablonlarını buraya koyun
```

## 💻 Kullanım

### Temel Kullanım

`xml/` klasörüne XML dosyalarınızı koyun ve çalıştırın:

```bash
php convert.php
```

### Yapılandırma

`convert.php` dosyasındaki ayarları düzenleyebilirsiniz:

```php
// Klasör yolları
$xmlDir = __DIR__ . DIRECTORY_SEPARATOR . 'xml';
$pdfDir = __DIR__ . DIRECTORY_SEPARATOR . 'pdf';
$xsltDir = __DIR__ . DIRECTORY_SEPARATOR . 'templates';

// Ayarlar
$overwrite = true;              // Var olan PDF'lerin üstüne yaz
$deleteAfterConvert = false;    // Başarılı dönüşümden sonra XML'i sil
```

### XSLT Şablonu ile Kullanım

XSLT şablonları `templates/` klasörüne yerleştirilir. Sistem dosya adına göre otomatik şablon seçer:

- Dosya adı `1-` ile başlıyorsa → `earsiv.xslt` kullanılır
- Dosya adı `2-` ile başlıyorsa → `efatura.xslt` kullanılır

**Örnek:**
```
xml/
├── 1-fatura-001.xml    → earsiv.xslt kullanılır
├── 2-fatura-002.xml    → efatura.xslt kullanılır
└── fatura-003.xml      → XSLT kullanılmaz (fallback)
```

### Programatik Kullanım

```php
require __DIR__ . '/vendor/autoload.php';
require __DIR__ . '/XmlToPdfBatchConverter.php';
require __DIR__ . '/Logger.php';

$logger = new Logger();

$converter = new XmlToPdfBatchConverter(
    'xml',                      // XML klasörü
    'pdf',                      // PDF klasörü
    null,                       // XSLT dosyası (null = otomatik seçim)
    false,                      // Overwrite
    false,                      // Delete after convert
    $logger,                    // Logger
    'templates'                 // XSLT klasörü
);

$result = $converter->convertAll();

echo "Başarılı: {$result['converted']}\n";
echo "Atlandı: {$result['skipped']}\n";
echo "Başarısız: {$result['failed']}\n";
```

## 📁 Proje Yapısı

```
xml-to-pdf/
├── convert.php                 # Ana çalıştırma dosyası
├── XmlToPdfBatchConverter.php  # Ana converter sınıfı
├── Logger.php                  # Loglama sınıfı
├── composer.json               # Composer bağımlılıkları
├── README.md                  # Bu dosya
├── .gitignore                 # Git ignore kuralları
├── templates/                 # XSLT şablonları
│   ├── earsiv.xslt
│   └── efatura.xslt
├── xml/                       # XML dosyaları (gitignore)
├── pdf/                       # PDF çıktıları (gitignore)
└── logs/                      # Log dosyaları (gitignore)
```

## 📝 Loglama

Log dosyaları `logs/` klasöründe günlük olarak oluşturulur. Dosya formatı: `log-YYYY-MM-DD.txt`

**Log seviyeleri:**
- **INFO**: Normal işlem bilgileri
- **WARNING**: Uyarı mesajları
- **ERROR**: Hata mesajları

**Örnek log:**
```
[2026-01-11 19:42:23] [INFO] Dönüştürme işlemi başlatıldı
[2026-01-11 19:42:23] [INFO] Dönüştürme başarılı {"xml":"1-fatura.xml","pdf":"1-fatura.pdf"}
```

## 🔧 Sorun Giderme

### "wkhtmltopdf binary bulunamadı" hatası

wkhtmltopdf'in yüklü olduğundan emin olun:

```bash
# Kontrol et
wkhtmltopdf --version

# Windows'ta genellikle şu yollarda bulunur:
# C:\Program Files\wkhtmltopdf\bin\wkhtmltopdf.exe
# C:\Program Files (x86)\wkhtmltopdf\bin\wkhtmltopdf.exe
```

### "XSL extension not enabled" hatası

PHP XSL extension'ını etkinleştirin:

**Linux:**
```bash
sudo apt-get install php-xsl
```

**Windows:**
`php.ini` dosyasında `extension=xsl` satırını uncomment edin.

### PDF boş veya bozuk görünüyor

1. HTML debug dosyasını kontrol edin (hata durumunda `pdf/error_*.html` oluşur)
2. XSLT şablonunuzun doğru olduğundan emin olun
3. Log dosyalarını kontrol edin (`logs/log-YYYY-MM-DD.txt`)

### Composer bağımlılıkları yüklenmiyor

```bash
composer install --no-dev
```

## 📊 Sonuç Formatı

`convertAll()` metodu aşağıdaki formatta bir array döndürür:

```php
[
    'converted' => 5,    // Başarıyla dönüştürülen dosya sayısı
    'skipped' => 2,      // Atlanan dosya sayısı (zaten PDF varsa)
    'failed' => 1,       // Başarısız dosya sayısı
    'details' => [       // Detaylı sonuçlar
        [
            'xml' => 'path/to/file.xml',
            'pdf' => 'path/to/file.pdf',
            'status' => 'converted', // converted, skipped, failed
            'message' => '...'       // Hata mesajı (varsa)
        ],
        // ...
    ]
]
```

## 🎯 Kullanım Senaryoları

### Senaryo 1: Basit Dönüştürme

```bash
# XML dosyalarını xml/ klasörüne koyun
php convert.php
# PDF'ler pdf/ klasörüne kaydedilir
```

### Senaryo 2: XML'leri Otomatik Silme

`convert.php` dosyasında:
```php
$deleteAfterConvert = true; // Başarılı dönüşümden sonra XML'i sil
```

### Senaryo 3: Özel XSLT Şablonu

Yeni bir XSLT şablonu eklemek için:
1. `templates/` klasörüne `.xslt` dosyası ekleyin
2. `XmlToPdfBatchConverter.php` dosyasındaki `determineXsltFile()` metodunu güncelleyin


## 📄 Lisans

Bu proje özel kullanım içindir.

## 📞 Destek

Sorularınız için GitHub Issues kullanabilirsiniz.
