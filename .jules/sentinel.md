## YYYY-MM-DD - Path Traversal via String.startsWith()
**Vulnerability:** Validating directory containment using `String.startsWith()` is insecure because it incorrectly matches sibling directories with the same prefix (e.g., `/dir_fake` passes the check for `/dir`).
**Learning:** This is a common anti-pattern in Java Android applications that can lead to path traversal vulnerabilities, exposing unintended files.
**Prevention:** Always use `FileUtils.isPathInDirPath(path, dirPath, true)` to securely validate that a path is contained within a specific directory.
