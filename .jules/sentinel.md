## 2025-02-27 - [Prevent Path Traversal in FileReceiverActivity]
**Vulnerability:** FileReceiverActivity accepts a filename from an Intent and creates a new file using it. If the filename is not sanitized and contains directory traversal characters like `../`, it can write a file outside the intended download directory.
**Learning:** Intent-based path traversal can occur when external input is used directly as a filename to save a file.
**Prevention:** Always validate that the canonical path of the output file starts with the canonical path of the intended output directory.
