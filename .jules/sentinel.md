## 2024-05-18 - Zip Slip Vulnerability in Bootstrap Extraction
**Vulnerability:** Zip extraction code in `TermuxInstaller.java` lacked path traversal checks, potentially allowing a maliciously crafted `bootstrap.zip` to write files outside of the `TERMUX_STAGING_PREFIX_DIR_PATH` (Zip Slip).
**Learning:** Even though zip files might currently be sourced locally from a trusted shared library, defensive programming dictates that extraction logic should always validate the destination canonical path against the intended base directory.
**Prevention:** Always validate `extractedFile.getCanonicalPath().startsWith(baseDir.getCanonicalPath() + File.separator)` when extracting zip files. Move calculation of the base directory's canonical path outside the extraction loop to improve performance.
