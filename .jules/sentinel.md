## 2024-05-24 - Path Traversal via startsWith Anti-Pattern
**Vulnerability:** Path traversal possible by bypassing directory containment checks that rely on `String.startsWith()` (e.g., matching a sibling directory with the same prefix).
**Learning:** Using `String.startsWith()` to validate that a path is inside a directory is insecure because it fails to account for path boundaries (e.g., `/dir` matches `/dir_fake`).
**Prevention:** Always use `FileUtils.isPathInDirPath()` which correctly normalizes paths and enforces directory boundaries.
