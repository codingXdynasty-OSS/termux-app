
## 2024-05-24 - [Path Traversal via startsWith String Prefix Check]
**Vulnerability:** Path traversal bypassing prefix string matching (e.g. `path.startsWith(TermuxConstants.TERMUX_FILES_DIR_PATH)`).
**Learning:** `startsWith` on strings is insufficient for path containment checks. A path like `/data/data/com.termux/files-backup/secret.txt` starts with `/data/data/com.termux/files`, meaning it would bypass validation and access unauthorized locations outside the intended directory.
**Prevention:** When doing prefix matching for paths, always append a trailing slash `/` or use exact match: `path.startsWith(prefix + "/") || path.equals(prefix)`.
