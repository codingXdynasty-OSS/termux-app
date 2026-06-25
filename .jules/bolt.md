## 2024-05-14 - [Character width calculation fast-path]
**Learning:** In terminal rendering applications, `WcWidth.width` is evaluated for almost every character printed. Bypassing complex Unicode rules for basic ASCII (32-126) yields significant micro-optimization wins in tight rendering loops.
**Action:** Always look for fast-paths for common ASCII/Latin cases before processing full Unicode/localization rules in text-heavy rendering engines.
