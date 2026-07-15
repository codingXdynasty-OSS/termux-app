## 2024-05-24 - Path Traversal in TermuxOpenReceiver
**Vulnerability:** In `TermuxOpenReceiver.java`, directory containment validation was using `String.startsWith()` which is insecure as it matches sibling directories with the same prefix.
**Learning:** Using `String.startsWith()` for path validation incorrectly matches sibling directories (e.g., `/dir_fake` passes the check for `/dir`), leading to path traversal vulnerabilities.
**Prevention:** Always use `FileUtils.isPathInDirPath()` with the `ensureUnder` flag for secure path validation.
