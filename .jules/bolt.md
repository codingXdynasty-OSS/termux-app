## 2026-07-07 - Fast Path for Basic ASCII Rendering
**Learning:** Terminal rendering operations (e.g., in WcWidth or TerminalRow) process characters sequentially; basic printable ASCII characters (ucs >= 32 and ucs <= 126) constitute the vast majority of processed text. The default path required evaluating multiple control character conditions before identifying printable width.
**Action:** Always add early fast paths for this range (e.g., `if (ucs >= 32 && ucs <= 126) return 1;`) to bypass complex branching for the most common input in high-throughput rendering paths.
