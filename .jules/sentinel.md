## 2026-08-22 - Fix Path Traversal in startsWith() checks
**Vulnerability:** Validating directory containment using `String.startsWith()` is an insecure path traversal anti-pattern. Sibling directories with the same prefix (e.g., `/dir_fake`) will pass the check for `/dir`.
**Learning:** Path validation needs to use exact matching or ensure the path is genuinely within the target directory, such as using `FileUtils.isPathInDirPath()` which correctly validates the path segments.
**Prevention:** Use `path.equals(dirPath) || FileUtils.isPathInDirPath(path, dirPath, true)` for secure path validation instead of `String.startsWith()`.
