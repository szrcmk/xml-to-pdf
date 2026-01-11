<?php
declare(strict_types=1);

use Knp\Snappy\Pdf;

final class XmlToPdfBatchConverter
{
    private string $xmlDir;
    private string $pdfDir;
    private ?string $xsltFile;
    private ?string $xsltDir;
    private bool $overwrite;
    private bool $deleteAfterConvert;
    private ?Logger $logger;

    /**
     * @param string      $xmlDir             XML klasörü (örn: C:\laragon\www\xml-to-pdf\xml)
     * @param string      $pdfDir             PDF klasörü (örn: C:\laragon\www\xml-to-pdf\pdf)
     * @param string|null $xsltFile           (Opsiyonel) XSLT dosyası yolu (null ise dosya adına göre otomatik seçilir)
     * @param bool        $overwrite          true ise var olan PDF'lerin üstüne yazar
     * @param bool        $deleteAfterConvert true ise başarılı dönüşümden sonra XML dosyasını siler
     * @param Logger|null $logger             (Opsiyonel) Logger instance
     * @param string|null $xsltDir            (Opsiyonel) XSLT şablonlarının bulunduğu klasör
     */
    public function __construct(
        string $xmlDir,
        string $pdfDir,
        ?string $xsltFile = null,
        bool $overwrite = false,
        bool $deleteAfterConvert = false,
        ?Logger $logger = null,
        ?string $xsltDir = null
    ) {
        $this->xmlDir = rtrim($xmlDir, "\\/ ");
        $this->pdfDir = rtrim($pdfDir, "\\/ ");
        $this->xsltFile = $xsltFile ? rtrim($xsltFile, "\\/ ") : null;
        $this->xsltDir = $xsltDir ? rtrim($xsltDir, "\\/ ") : null;
        $this->overwrite = $overwrite;
        $this->deleteAfterConvert = $deleteAfterConvert;
        $this->logger = $logger;
    }

    /**
     * @return array{converted:int, skipped:int, failed:int, details: array<int, array{xml:string,pdf:string,status:string,message?:string}>}
     */
    public function convertAll(): array
    {
        $this->assertDirectories();

        $this->log('info', 'Dönüştürme işlemi başlatıldı', [
            'xmlDir' => $this->xmlDir,
            'pdfDir' => $this->pdfDir,
            'deleteAfterConvert' => $this->deleteAfterConvert,
        ]);

        $results = [
            'converted' => 0,
            'skipped'   => 0,
            'failed'    => 0,
            'details'   => [],
        ];

        $it = new DirectoryIterator($this->xmlDir);

        foreach ($it as $fileInfo) {
            if ($fileInfo->isDot() || !$fileInfo->isFile()) {
                continue;
            }

            $ext = strtolower($fileInfo->getExtension());
            if ($ext !== 'xml') {
                continue; // .XML dahil (lowercase kontrolü)
            }

            $xmlPath = $fileInfo->getPathname();
            $baseName = $fileInfo->getBasename('.' . $fileInfo->getExtension());
            $pdfPath = $this->pdfDir . DIRECTORY_SEPARATOR . $baseName . '.pdf';

            if (is_file($pdfPath) && !$this->overwrite) {
                $results['skipped']++;
                $results['details'][] = [
                    'xml' => $xmlPath,
                    'pdf' => $pdfPath,
                    'status' => 'skipped',
                    'message' => 'PDF already exists (overwrite=false)',
                ];
                $this->log('info', 'Dosya atlandı (PDF zaten mevcut)', ['xml' => $xmlPath, 'pdf' => $pdfPath]);
                continue;
            }

            try {
                $this->log('info', 'Dönüştürme başlatıldı', ['xml' => $xmlPath]);
                $this->log('info', 'XML -> HTML dönüşümü başlatılıyor', ['xml' => $xmlPath]);
                $html = $this->xmlToHtml($xmlPath);
                $this->log('info', 'HTML -> PDF dönüşümü başlatılıyor', ['xml' => $xmlPath, 'htmlSize' => strlen($html)]);
                $this->htmlToPdf($html, $pdfPath);
                $this->log('info', 'PDF oluşturuldu', ['pdf' => $pdfPath, 'size' => filesize($pdfPath)]);

                // Başarılı dönüşümden sonra XML dosyasını sil
                if ($this->deleteAfterConvert) {
                    if (unlink($xmlPath)) {
                        $this->log('info', 'XML dosyası silindi', ['xml' => $xmlPath]);
                    } else {
                        $this->log('warning', 'XML dosyası silinemedi', ['xml' => $xmlPath]);
                    }
                }

                $results['converted']++;
                $results['details'][] = [
                    'xml' => $xmlPath,
                    'pdf' => $pdfPath,
                    'status' => 'converted',
                ];
                $this->log('info', 'Dönüştürme başarılı', ['xml' => $xmlPath, 'pdf' => $pdfPath]);
            } catch (Throwable $e) {
                $results['failed']++;
                $results['details'][] = [
                    'xml' => $xmlPath,
                    'pdf' => $pdfPath,
                    'status' => 'failed',
                    'message' => $e->getMessage(),
                ];
                $this->log('error', 'Dönüştürme başarısız', [
                    'xml' => $xmlPath,
                    'error' => $e->getMessage(),
                ]);
            }
        }

        $this->log('info', 'Dönüştürme işlemi tamamlandı', [
            'converted' => $results['converted'],
            'skipped' => $results['skipped'],
            'failed' => $results['failed'],
        ]);

        return $results;
    }

    private function assertDirectories(): void
    {
        if (!is_dir($this->xmlDir)) {
            throw new RuntimeException("XML directory not found: {$this->xmlDir}");
        }

        if (!is_dir($this->pdfDir)) {
            if (!mkdir($this->pdfDir, 0775, true) && !is_dir($this->pdfDir)) {
                throw new RuntimeException("Could not create PDF directory: {$this->pdfDir}");
            }
        }

        if ($this->xsltFile !== null && !is_file($this->xsltFile)) {
            throw new RuntimeException("XSLT file not found: {$this->xsltFile}");
        }
    }

    private function xmlToHtml(string $xmlPath): string
    {
        $xml = new DOMDocument();
        $xml->preserveWhiteSpace = false;
        $xml->formatOutput = true;

        if (!$xml->load($xmlPath)) {
            throw new RuntimeException("Invalid XML: {$xmlPath}");
        }

        // XSLT dosyasını belirle (manuel verilmişse onu kullan, yoksa dosya adına göre otomatik seç)
        $xsltFile = $this->xsltFile;
        if ($xsltFile === null) {
            $xsltFile = $this->determineXsltFile($xmlPath);
        }

        // XSLT kullanılacaksa: XML -> HTML
        if ($xsltFile !== null) {
            if (!class_exists('XSLTProcessor')) {
                throw new RuntimeException("XSL extension not enabled (ext-xsl).");
            }

            if (!is_file($xsltFile)) {
                throw new RuntimeException("XSLT file not found: {$xsltFile}");
            }

            $xsl = new DOMDocument();
            if (!$xsl->load($xsltFile)) {
                throw new RuntimeException("Invalid XSLT: {$xsltFile}");
            }

            $proc = new XSLTProcessor();
            $proc->importStylesheet($xsl);

            $this->log('info', 'XSLT şablonu kullanılıyor', ['xslt' => $xsltFile, 'xml' => basename($xmlPath)]);
            $html = $proc->transformToXML($xml);
            if ($html === false) {
                throw new RuntimeException("XSLT transform failed for: {$xmlPath}");
            }

            return $html;
        }

        // Fallback: XML'i pre içinde bas
        $escaped = htmlspecialchars($xml->saveXML() ?: '', ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');

        return <<<HTML
<!doctype html>
<html lang="tr">
<head>
  <meta charset="utf-8">
  <style>
    body { font-family: DejaVu Sans, Arial, sans-serif; font-size: 11px; }
    h1 { font-size: 14px; margin: 0 0 10px 0; }
    pre { white-space: pre-wrap; word-wrap: break-word; }
    .meta { color: #666; margin-bottom: 10px; }
  </style>
</head>
<body>
  <h1>XML İçeriği</h1>
  <div class="meta">Kaynak: {$this->escapeHtml($xmlPath)}</div>
  <pre>{$escaped}</pre>
</body>
</html>
HTML;
    }

    private function htmlToPdf(string $html, string $pdfPath): void
    {
        if (!class_exists(Pdf::class)) {
            throw new RuntimeException("KnpSnappy not installed. Run: composer require knplabs/knp-snappy");
        }

        // HTML'i temizle - sadece JavaScript'i kaldır, CSS'e dokunma (wkhtmltopdf tarayıcı gibi render eder)
        $html = $this->cleanHtmlForPdf($html);
        
        $this->log('info', 'HTML yükleniyor...', ['htmlLength' => strlen($html)]);
        
        try {
            // wkhtmltopdf binary yolunu bul (Windows için)
            $wkhtmltopdfPath = $this->findWkhtmltopdfBinary();
            
            if ($wkhtmltopdfPath === null) {
                throw new RuntimeException("wkhtmltopdf binary bulunamadı. Lütfen wkhtmltopdf'i yükleyin: https://wkhtmltopdf.org/downloads.html");
            }
            
            // Windows'ta boşluk içeren yollar için yolu düzelt
            if (strpos($wkhtmltopdfPath, ' ') !== false && PHP_OS_FAMILY === 'Windows') {
                // Yolu tırnak içine al
                $wkhtmltopdfPath = '"' . $wkhtmltopdfPath . '"';
            }
            
            $snappy = new Pdf($wkhtmltopdfPath);
            
            // PDF ayarları - kenar boşlukları sıfır
            $snappy->setOption('margin-left', '0mm');
            $snappy->setOption('margin-right', '0mm');
            $snappy->setOption('margin-top', '0mm');
            $snappy->setOption('margin-bottom', '0mm');
            $snappy->setOption('page-size', 'A4');
            $snappy->setOption('orientation', 'Portrait');
            $snappy->setOption('encoding', 'UTF-8');
            $snappy->setOption('enable-local-file-access', true);
            $snappy->setOption('no-outline', true);
            $snappy->setOption('disable-smart-shrinking', false);
            
            $this->log('info', 'PDF render ediliyor... (bu işlem büyük dosyalar için uzun sürebilir)');
            
            // PDF oluştur
            $snappy->generateFromHtml($html, $pdfPath);
            
            // PDF boyutunu kontrol et
            if (!file_exists($pdfPath) || filesize($pdfPath) < 2000) {
                throw new RuntimeException("PDF output is too small or empty. Check HTML structure.");
            }
            
            $this->log('info', 'PDF dosyası kaydedildi', ['pdf' => $pdfPath, 'size' => filesize($pdfPath)]);
        } catch (Throwable $e) {
            $errorMsg = $e->getMessage();
            $this->log('error', 'PDF render hatası', [
                'error' => $errorMsg,
                'file' => $e->getFile(),
                'line' => $e->getLine(),
            ]);
            throw new RuntimeException("PDF render failed: {$errorMsg}", 0, $e);
        }
    }
    
    private function findWkhtmltopdfBinary(): ?string
    {
        // Önce PATH'te kontrol et (Linux ve Windows için)
        $output = [];
        $returnVar = 0;
        @exec('wkhtmltopdf --version 2>&1', $output, $returnVar);
        if ($returnVar === 0) {
            return 'wkhtmltopdf';
        }
        
        // Windows için olası yollar
        if (PHP_OS_FAMILY === 'Windows') {
            $possiblePaths = [
                'C:\\Program Files\\wkhtmltopdf\\bin\\wkhtmltopdf.exe',
                'C:\\Program Files (x86)\\wkhtmltopdf\\bin\\wkhtmltopdf.exe',
                'C:\\wkhtmltopdf\\bin\\wkhtmltopdf.exe',
            ];
            
            foreach ($possiblePaths as $path) {
                if (file_exists($path)) {
                    return $path;
                }
            }
        }
        
        // Linux için olası yollar
        if (PHP_OS_FAMILY === 'Linux') {
            $possiblePaths = [
                '/usr/bin/wkhtmltopdf',
                '/usr/local/bin/wkhtmltopdf',
                '/opt/wkhtmltopdf/bin/wkhtmltopdf',
            ];
            
            foreach ($possiblePaths as $path) {
                if (file_exists($path) && is_executable($path)) {
                    return $path;
                }
            }
        }
        
        return null;
    }

    /**
     * PDF için HTML'i temizler - JavaScript ve sorunlu elementleri kaldırır
     */
    private function cleanHtmlForPdf(string $html): string
    {
        // wkhtmltopdf tarayıcı gibi render eder, bu yüzden XSLT şablonuna hiç dokunmuyoruz!
        // Sadece JavaScript'i kaldırıyoruz (wkhtmltopdf JavaScript çalıştırabilir ama QRCode kodu gereksiz)
        
        // 1. JavaScript'i kaldır (QRCode kodu gereksiz, PDF'te çalışmaz)
        $html = preg_replace('/<script\b[^<]*(?:(?!<\/script>)<[^<]*)*<\/script>/is', '', $html);
        $html = preg_replace('/<!\[CDATA\[.*?\]\]>/is', '', $html);
        $html = preg_replace('/<script[^>]*>[\s\S]*?<\/script>/is', '', $html);
        
        // 2. XML encoding tag'ini kaldır
        $html = preg_replace('/<\?xml[^>]*\?>/i', '', $html);
        
        // 3. Body margin'lerini sıfırla (sayfa kenar boşlukları için)
        $html = preg_replace('/<body([^>]*)>/i', '<body$1 style="margin:0; padding:0;">', $html);
        
        // XSLT şablonunun CSS'ine dokunmuyoruz - wkhtmltopdf tarayıcı gibi render eder!
        return $html;
    }

    private function escapeHtml(string $s): string
    {
        return htmlspecialchars($s, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }

    /**
     * XML dosyasının adına göre uygun XSLT şablonunu belirler
     * 1- ile başlıyorsa -> earsiv.xslt
     * 2- ile başlıyorsa -> efatura.xslt
     */
    private function determineXsltFile(string $xmlPath): ?string
    {
        if ($this->xsltDir === null) {
            // XSLT klasörü belirtilmemişse, XML klasörünün üst dizinindeki templates klasörünü kullan
            $this->xsltDir = dirname($this->xmlDir) . DIRECTORY_SEPARATOR . 'templates';
        }

        if (!is_dir($this->xsltDir)) {
            $this->log('warning', 'XSLT klasörü bulunamadı, fallback kullanılacak', ['xsltDir' => $this->xsltDir]);
            return null;
        }

        $fileName = basename($xmlPath);
        
        // Dosya adı 1- ile başlıyorsa e-arşiv şablonu
        if (strpos($fileName, '1-') === 0) {
            $xsltFile = $this->xsltDir . DIRECTORY_SEPARATOR . 'earsiv.xslt';
            if (is_file($xsltFile)) {
                return $xsltFile;
            }
            $this->log('warning', 'e-arşiv XSLT şablonu bulunamadı', ['xslt' => $xsltFile]);
        }
        
        // Dosya adı 2- ile başlıyorsa e-fatura şablonu
        if (strpos($fileName, '2-') === 0) {
            $xsltFile = $this->xsltDir . DIRECTORY_SEPARATOR . 'efatura.xslt';
            if (is_file($xsltFile)) {
                return $xsltFile;
            }
            $this->log('warning', 'e-fatura XSLT şablonu bulunamadı', ['xslt' => $xsltFile]);
        }

        // Uygun şablon bulunamadı
        $this->log('info', 'Dosya adına göre XSLT şablonu bulunamadı, fallback kullanılacak', ['fileName' => $fileName]);
        return null;
    }

    private function log(string $level, string $message, array $context = []): void
    {
        if ($this->logger !== null) {
            switch ($level) {
                case 'info':
                    $this->logger->info($message, $context);
                    break;
                case 'warning':
                    $this->logger->warning($message, $context);
                    break;
                case 'error':
                    $this->logger->error($message, $context);
                    break;
                default:
                    $this->logger->info($message, $context);
                    break;
            }
        }
    }
}