## 2024-05-25 - Fix Path Traversal in TermuxOpenReceiver
**Vulnerability:** Insecure directory containment validation using `String.startsWith()` in `TermuxOpenReceiver.java`.
**Learning:** `String.startsWith()` incorrectly matches sibling directories with the same prefix (e.g., `/dir_fake` passes the check for `/dir`), leading to Path Traversal vulnerabilities.
**Prevention:** Always use `FileUtils.isPathInDirPath(path, dirPath, ensureUnder)` for secure path validation instead of `String.startsWith()`.
