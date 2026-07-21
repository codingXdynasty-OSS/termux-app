## 2024-05-14 - Path Traversal in TermuxDocumentsProvider
**Vulnerability:** Checking if a path is inside a directory using `String.startsWith()` is an insecure path traversal anti-pattern. A malicious path like `/data/data/com.termux/files/home_fake` would bypass the check for `/data/data/com.termux/files/home`.
**Learning:** Always use `FileUtils.isPathInDirPath()` or similar methods to securely validate directory containment instead of simple string prefix checks.
**Prevention:** Avoid `String.startsWith()` for path containment checks and always use `FileUtils.isPathInDirPath()` for secure path validation.
