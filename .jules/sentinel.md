## 2024-05-23 - Fix path traversal vulnerability in TermuxDocumentsProvider
**Vulnerability:** Path traversal risk using `String.startsWith()` for validating directory containment.
**Learning:** `String.startsWith()` can incorrectly match sibling directories (e.g., `/dir_fake` matches `/dir`).
**Prevention:** Always use `path.equals(dirPath) || FileUtils.isPathInDirPath(path, dirPath, true)` for secure directory containment validation.
