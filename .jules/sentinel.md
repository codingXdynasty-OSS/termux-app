## 2025-02-14 - Fix Path Traversal in FileReceiverActivity
**Vulnerability:** Path traversal in `FileReceiverActivity` where untrusted file names from external Intents were used directly to create files in Termux internal storage, potentially allowing arbitrary file writes.
**Learning:** External intents (e.g., `Intent.EXTRA_SUBJECT` or `OpenableColumns.DISPLAY_NAME`) can contain malicious payloads and should never be trusted.
**Prevention:** Always sanitize input paths using existing utilities (e.g., `FileUtils.sanitizeFileName`) before performing file I/O operations with externally sourced data.
