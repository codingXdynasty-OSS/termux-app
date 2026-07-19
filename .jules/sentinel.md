## 2024-05-24 - [Fix Path Traversal in TermuxOpenReceiver]
**Vulnerability:** The `TermuxOpenReceiver.ContentProvider.openFile()` used `String.startsWith()` to validate directory containment, which is susceptible to path traversal attacks (e.g., matching a sibling directory with the same prefix).
**Learning:** Using `String.startsWith()` for path verification is an insecure pattern. It incorrectly matches non-child paths that start with the target directory path.
**Prevention:** Always use a dedicated path resolution and verification method, such as `FileUtils.isPathInDirPath()`, which correctly canonicalizes and compares directories to ensure genuine containment.
