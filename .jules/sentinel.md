## 2024-05-24 - Fix Path Traversal in File Validation
**Vulnerability:** Insecure path validation using `String.startsWith()` allows path traversal because it incorrectly matches sibling directories with the same prefix (e.g., `/dir_fake` passes the check for `/dir`).
**Learning:** `String.startsWith()` is unsafe for validating directory containment. In the Termux codebase, this allowed potential path traversal in exported content providers (`TermuxOpenReceiver` and `TermuxDocumentsProvider`).
**Prevention:** Always use `FileUtils.isPathInDirPath(path, dirPath, ensureUnder)` for secure path validation. To securely validate that a path is within OR exactly equal to a directory, use the pattern: `path.equals(dirPath) || FileUtils.isPathInDirPath(path, dirPath, true)`.
