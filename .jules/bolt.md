## 2025-02-17 - Fast path for printable ASCII characters in wcwidth
**Learning:** Termux terminal rendering operations process characters sequentially and invoke `WcWidth.width(int ucs)` very frequently. Basic printable ASCII characters constitute the vast majority of processed text, making early fast paths for this range a highly effective performance pattern.
**Action:** Added a fast path in `WcWidth.width` for basic printable ASCII characters (ucs >= 32 and ucs <= 126) which returns 1 immediately, reducing the need for further bounds checks and binary searches for these common characters.
