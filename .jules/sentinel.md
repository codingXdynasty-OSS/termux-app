## 2026-07-23 - Insecure Directory Containment Check
**Vulnerability:** Path traversal anti-pattern where `String.startsWith()` is used to validate if a path is inside a specific directory. This incorrectly allows sibling directories with the same prefix to pass validation (e.g., `/data/.../home_fake` passes the check for `/data/.../home`).
**Learning:** `String.startsWith()` is fundamentally flawed for directory containment checks because it matches substrings blindly, ignoring directory boundaries (the slash `/`).
**Prevention:** Always use a dedicated path utility like `FileUtils.isPathInDirPath()` which explicitly checks for the trailing slash (e.g., checking if it starts with `/data/.../home/`), avoiding sibling path traversal.
