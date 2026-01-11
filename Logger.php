<?php
declare(strict_types=1);

final class Logger
{
    private string $logDir;
    private string $logFile;

    public function __construct(string $logDir = null)
    {
        $this->logDir = $logDir ?? __DIR__ . DIRECTORY_SEPARATOR . 'logs';
        $this->ensureLogDirectory();
        $this->logFile = $this->logDir . DIRECTORY_SEPARATOR . 'log-' . date('Y-m-d') . '.txt';
    }

    private function ensureLogDirectory(): void
    {
        if (!is_dir($this->logDir)) {
            if (!mkdir($this->logDir, 0775, true) && !is_dir($this->logDir)) {
                throw new RuntimeException("Could not create log directory: {$this->logDir}");
            }
        }
    }

    public function info(string $message, array $context = []): void
    {
        $this->write('INFO', $message, $context);
    }

    public function warning(string $message, array $context = []): void
    {
        $this->write('WARNING', $message, $context);
    }

    public function error(string $message, array $context = []): void
    {
        $this->write('ERROR', $message, $context);
    }

    private function write(string $level, string $message, array $context = []): void
    {
        $timestamp = date('Y-m-d H:i:s');
        $contextStr = empty($context) ? '' : ' ' . json_encode($context, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        $logLine = "[{$timestamp}] [{$level}] {$message}{$contextStr}" . PHP_EOL;

        if (file_put_contents($this->logFile, $logLine, FILE_APPEND | LOCK_EX) === false) {
            error_log("Failed to write to log file: {$this->logFile}");
        }
    }
}

