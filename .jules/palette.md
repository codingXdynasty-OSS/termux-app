## 2024-05-24 - Restoring interaction feedback for keyboard and touch
**Learning:** Setting `android:background="@null"` on interactive elements like ImageButtons removes default touch ripple effects and keyboard focus visibility, harming accessibility and UX.
**Action:** Use `?android:attr/selectableItemBackgroundBorderless` or `?android:attr/selectableItemBackground` to provide native feedback compatible with minimum SDK requirements.
