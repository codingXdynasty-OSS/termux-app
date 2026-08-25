## 2026-08-25 - Fast path for ASCII in terminal rendering
**Learning:** Termux terminal rendering operations (e.g., in WcWidth or TerminalRow) process characters sequentially; basic printable ASCII characters (ucs >= 32 and ucs <= 126) constitute the vast majority of processed text, making early fast paths for this range a highly effective performance pattern.
**Action:** Add an early return for ASCII characters in `WcWidth.width(int ucs)` to skip expensive checks like `Character.isHighSurrogate()` or binary searches in zero-width/wide tables.
