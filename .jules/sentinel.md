## 2026-08-26 - Path Traversal Vulnerability with startsWith
**Vulnerability:** Path traversal risk found in `TermuxDocumentsProvider.java` using `String.startsWith()` for directory containment checks.
**Learning:** `String.startsWith()` can incorrectly match sibling directories with the same prefix (e.g., `/dir_fake` passes the check for `/dir`), creating a path traversal vulnerability.
**Prevention:** Always use `FileUtils.isPathInDirPath()` to securely validate directory containment instead of `String.startsWith()`.
