
## 2026-07-09 - Restore Ripple/Focus Feedback on Icon Buttons
**Learning:** Interactive components like ImageButtons that explicitly set `android:background="@null"` lose crucial interaction feedback (touch ripple and keyboard focus). This severely degrades the experience for keyboard navigators and touch users by hiding state changes.
**Action:** Use `?android:attr/selectableItemBackgroundBorderless` (or `?android:attr/selectableItemBackground`) instead of `@null` for interactive elements that need a transparent background to maintain native interaction and accessibility feedback.
