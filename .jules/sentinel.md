## 2024-07-08 - Secure PendingIntents with FLAG_IMMUTABLE
**Vulnerability:** PendingIntents created without FLAG_IMMUTABLE.
**Learning:** Android 12+ requires PendingIntents to declare mutability. Without FLAG_IMMUTABLE, external apps could potentially intercept and modify the intent, leading to privilege escalation or unauthorized actions.
**Prevention:** Always use PendingIntent.FLAG_IMMUTABLE (or FLAG_MUTABLE if explicitly needed) when creating PendingIntents, combined with other flags using bitwise OR.
