## 2023-10-27 - [Path Traversal in FileReceiverActivity]
**Vulnerability:** A path traversal vulnerability was found in `FileReceiverActivity` where malicious file names containing `../` sequences could be used to write files outside the intended downloads directory.
**Learning:** `new File(dir, path)` does not prevent path traversal if `path` contains `../`. The canonical path must be evaluated.
**Prevention:** Always validate that the canonical path of the generated `File` object starts with the canonical path of the intended directory (e.g. using `FileUtils.isPathInDirPath`).
