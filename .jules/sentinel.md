## 2024-05-15 - [Path Traversal in FileReceiverActivity]
**Vulnerability:** The FileReceiverActivity accepted unsanitized filenames via Intent data when receiving shared files. A malicious application could provide a filename containing directory traversal sequences (like `../`), allowing it to write files anywhere within the app's accessible filesystem, such as the `~/.termux/` config directory or executable bins.
**Learning:** External inputs like Intent Extras or Content Provider URIs must be treated as untrusted, especially when constructing file paths.
**Prevention:** Always validate that resolved file paths are safely contained within the intended base directory using utilities like `FileUtils.isPathInDirPath` before writing.
