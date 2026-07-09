## 2024-07-09 - [Fix Path Traversal in TermuxOpenReceiver]
**Vulnerability:** A path traversal vulnerability existed where `String.startsWith` was used to validate paths, which can be bypassed using relative `..` components or similarly named directories.
**Learning:** Checking directory paths via simple `startsWith` matching is insecure, even on canonical paths, because it might match sibling directories with the same prefix.
**Prevention:** Use `FileUtils.isPathInDirPath` which securely validates if a path strictly belongs within the expected parent directory.
