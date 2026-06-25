## 2024-06-25 - Regex Compilation Overhead
**Learning:** In Java, using `Pattern.compile(...).matcher(...).matches()` inside a frequently called method (like `FileUtils.isValidPermissionString`) introduces significant overhead due to object allocation and regex parsing on every invocation.
**Action:** When evaluating short, fixed-length strings with simple rules (like exactly 3 characters, constrained to specific sets), replace inline regex with direct string length and character index comparisons. This completely eliminates object allocation and executes orders of magnitude faster.
