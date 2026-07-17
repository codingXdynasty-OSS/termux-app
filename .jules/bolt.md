## 2025-01-30 - Add fast path for ASCII in WcWidth.width
**Learning:** Termux terminal rendering processes characters sequentially. Basic printable ASCII characters (ucs >= 32 and ucs <= 126) constitute the vast majority of processed text, making early fast paths for this range a highly effective performance pattern, saving cycles over control, zero-width, and wide character checks.
**Action:** Always check if a heavily-used method like WcWidth.width can benefit from an early return for the most common input ranges (like printable ASCII).
