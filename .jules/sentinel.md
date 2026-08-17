## 2026-08-17 - Path Traversal in TermuxOpenReceiver
**Vulnerability:** Path validation was incorrectly using `String.startsWith()` which can be bypassed by creating a sibling directory with the same prefix (e.g., `/data/data/com.termux/files_fake`).
**Learning:** Always use `FileUtils.isPathInDirPath(path, dirPath, true)` combined with `path.equals(dirPath)` for secure path containment checks instead of `String.startsWith()`.
**Prevention:** Utilize `FileUtils.isPathInDirPath(path, dirPath, true)` for directory containment verification to avoid matching paths that just share a common string prefix.
