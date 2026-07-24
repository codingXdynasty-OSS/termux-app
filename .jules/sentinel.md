## 2024-05-24 - Path Traversal via String.startsWith
**Vulnerability:** Validating directory containment using String.startsWith() allows path traversal by incorrectly matching sibling directories with the same prefix (e.g., /dir_fake passes the check for /dir).
**Learning:** When ensuring a file is restricted to a specific directory (like TERMUX_HOME_DIR_PATH), a simple prefix check is insufficient. It fails to verify the boundary character (trailing slash).
**Prevention:** Always use FileUtils.isPathInDirPath() with ensureUnder=true for secure path containment validation instead of String.startsWith().
