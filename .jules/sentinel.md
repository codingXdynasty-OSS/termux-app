## 2024-05-18 - Path Traversal via startsWith()
**Vulnerability:** Path traversal in file providers (`TermuxOpenReceiver$ContentProvider` and `TermuxDocumentsProvider`).
**Learning:** Checking boundary containment with `path.startsWith(DIR_PATH)` is insufficient, as it allows access to peer directories with the same prefix (e.g. `DIR_PATH + "_attack"`).
**Prevention:** Use a dedicated validation function like `FileUtils.isPathInDirPath` which verifies either `path.equals(DIR_PATH)` or `path.startsWith(DIR_PATH + "/")`, ensuring bounds are accurately enforced to true subdirectory limits.
