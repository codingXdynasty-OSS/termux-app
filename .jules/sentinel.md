## 2026-08-17 - [CRITICAL] Fix Path Traversal via startsWith()
**Vulnerability:** Insecure directory containment validation using `String.startsWith()` allows path traversal because it matches sibling directories sharing the same prefix (e.g. `/path_fake` matches `/path`).
**Learning:** Path traversal vulnerabilities can easily occur in Java when simple string matching is used for path validation rather than proper hierarchical file system path checks.
**Prevention:** Always use `FileUtils.isPathInDirPath(path, dirPath, true)` for secure directory containment checks instead of `String.startsWith()`. Since `isPathInDirPath` returns false for exact matches, combine it with `path.equals(dirPath)` if exact matches are permitted.
