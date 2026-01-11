<?php
// Bellek ve timeout ayarları
ini_set('memory_limit', '512M');
set_time_limit(300); // 5 dakika

require __DIR__ . '/vendor/autoload.php';
require __DIR__ . '/XmlToPdfBatchConverter.php';
require __DIR__ . '/Logger.php';

// Klasör yolları (relative paths kullanılıyor)
$xmlDir = __DIR__ . DIRECTORY_SEPARATOR . 'xml';
$pdfDir = __DIR__ . DIRECTORY_SEPARATOR . 'pdf';
$xsltFile = null; // XSLT dosyası yolu (null ise dosya adına göre otomatik seçilir: 1- -> e-arşiv, 2- -> e-fatura)
$xsltDir = __DIR__ . DIRECTORY_SEPARATOR . 'templates'; // XSLT şablonlarının bulunduğu klasör

// Ayarlar
$overwrite = true; // true ise var olan PDF'lerin üstüne yazar
$deleteAfterConvert = false; // true ise başarılı dönüşümden sonra XML dosyasını siler

// Logger oluştur
$logger = new Logger();

echo "XML to PDF Converter başlatılıyor..." . PHP_EOL;
echo "Bellek limiti: " . ini_get('memory_limit') . PHP_EOL;
echo "Timeout: " . ini_get('max_execution_time') . " saniye" . PHP_EOL;
echo PHP_EOL;

// Converter oluştur
$converter = new XmlToPdfBatchConverter(
    $xmlDir,
    $pdfDir,
    $xsltFile,
    $overwrite,
    $deleteAfterConvert,
    $logger,
    $xsltDir
);

// Dönüştürme işlemini başlat
echo "Dönüştürme işlemi başlatılıyor..." . PHP_EOL;
$startTime = microtime(true);

try {
    $result = $converter->convertAll();
    $endTime = microtime(true);
    $duration = round($endTime - $startTime, 2);
    
    echo "İşlem tamamlandı! (Süre: {$duration} saniye)" . PHP_EOL;
    echo PHP_EOL;
} catch (Throwable $e) {
    echo "HATA: " . $e->getMessage() . PHP_EOL;
    echo "Dosya: " . $e->getFile() . " (Satır: " . $e->getLine() . ")" . PHP_EOL;
    exit(1);
}

// Sonuçları göster
echo "=== Dönüştürme Sonuçları ===" . PHP_EOL;
echo "Başarılı: {$result['converted']}" . PHP_EOL;
echo "Atlandı: {$result['skipped']}" . PHP_EOL;
echo "Başarısız: {$result['failed']}" . PHP_EOL;
echo PHP_EOL;

if (!empty($result['details'])) {
    echo "Detaylar:" . PHP_EOL;
    foreach ($result['details'] as $detail) {
        echo "  - {$detail['status']}: " . basename($detail['xml']) . PHP_EOL;
        if (isset($detail['message'])) {
            echo "    Mesaj: {$detail['message']}" . PHP_EOL;
        }
    }
}