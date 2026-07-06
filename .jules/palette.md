## 2024-05-24 - Restore ripple effect for interactive ImageButtons
**Learning:** Explicitly setting `android:background="@null"` on interactive `ImageButton` components removes default interaction feedback (like touch ripples and keyboard focus states).
**Action:** Replace `android:background="@null"` with `android:background="?android:attr/selectableItemBackgroundBorderless"` (or `?android:attr/selectableItemBackground`) for interactive items to restore native touch ripple and keyboard focus visibility, which improves accessibility and provides visual interaction feedback.
