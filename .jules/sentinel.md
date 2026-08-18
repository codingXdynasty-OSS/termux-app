## 2026-08-18 - Fix Path Traversal in ContentProvider
**Vulnerability:** Insecure path validation using `String.startsWith()` in `TermuxOpenReceiver.java` and `TermuxDocumentsProvider.java`. This allows path traversal attacks if an attacker requests a path like `/data/data/com.termux/files_fake` instead of `/data/data/com.termux/files`.
**Learning:** `String.startsWith()` is an insecure anti-pattern for path validation. It incorrectly matches sibling directories with the same prefix.
**Prevention:** Always use secure path validation methods like `FileUtils.isPathInDirPath()` which correctly handles directory separators and prevents traversal attacks.
