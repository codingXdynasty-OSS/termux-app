## 2024-07-04 - [String.startsWith() for Directory Validation]
**Vulnerability:** Path traversal bypass in `TermuxOpenReceiver.java`.
**Learning:** Checking directory bounds using `path.startsWith(dir)` allows path traversal because `/dir_secret` will incorrectly pass a check for `/dir`.
**Prevention:** Always use robust path validation functions like `FileUtils.isPathInDirPath()` which handle directory separators and trailing slashes correctly, ensuring true containment.
