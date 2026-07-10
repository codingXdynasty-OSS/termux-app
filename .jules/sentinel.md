## 2024-05-25 - Fix Path Traversal in TermuxOpenReceiver
**Vulnerability:** Insecure directory validation using String.startsWith() in TermuxOpenReceiver.java.
**Learning:** startsWith can be bypassed if an attacker uses a sibling directory with the same prefix (e.g., /data/data/com.termux/files_malicious passes the check for /data/data/com.termux/files).
**Prevention:** Always use FileUtils.isPathInDirPath() to securely check if a path belongs to a specific directory.
