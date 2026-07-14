## 2024-05-24 - Fix path traversal in TermuxOpenReceiver
**Vulnerability:** Insecure path traversal via `String.startsWith()` in `TermuxOpenReceiver.java`.
**Learning:** `String.startsWith()` incorrectly matches sibling directories with the same prefix.
**Prevention:** Always use `FileUtils.isPathInDirPath()` for secure path validation.
