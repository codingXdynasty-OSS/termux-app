## 2024-05-18 - Zip Slip Path Traversal in Termux Installer
**Vulnerability:** A "Zip Slip" vulnerability where a maliciously crafted zip file could extract files or symlinks outside of the intended staging directory (`TERMUX_STAGING_PREFIX_DIR_PATH`) during bootstrap installation.
**Learning:** Checking canonical paths inside a loop for unchanging base directories (like `TERMUX_STAGING_PREFIX_DIR_PATH`) causes significant performance regression (I/O operation overhead).
**Prevention:** Compute the canonical path of unchanging directories *once* outside the loop, then compare the canonical path of extracted entries against this cached base path inside the loop.
