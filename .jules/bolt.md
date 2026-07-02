## 2024-05-18 - Fast paths for domain ranges in rendering

**Learning:** Terminal rendering operations (e.g. `setChar`, calculating `WcWidth`) iterate character by character. Code points are checked sequentially against ranges for control chars, zero-width chars, and wide characters. However, >90% of characters processed in typical terminal usage are basic printable ASCII.
**Action:** Always add a fast path (`if (ucs >= 32 && ucs <= 126) return 1;`) for printable ASCII early in character processing functions to bypass unnecessary checks, saving branching overhead for the common case.
