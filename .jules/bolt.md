## 2024-05-01 - [Fast path for ASCII in terminal width calculation]
**Learning:** Termux terminal rendering operations (e.g., in `WcWidth` or `TerminalRow`) process characters sequentially; basic printable ASCII characters (ucs >= 32 and ucs <= 126) constitute the vast majority of processed text, making early fast paths for this range a highly effective performance pattern.
**Action:** Always consider an early return fast path for printable ASCII characters when processing code points sequentially for performance.
