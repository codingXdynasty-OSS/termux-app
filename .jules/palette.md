## 2025-02-18 - Restore touch ripple and focus visibility on icon-only buttons
**Learning:** Termux UI custom layout components (e.g., interactive ImageButtons) sometimes lack default interaction feedback due to explicitly setting `android:background="@null"`. This hurts accessibility and touch responsiveness.
**Action:** To restore native touch ripple and keyboard focus visibility, replace `@null` with `?android:attr/selectableItemBackgroundBorderless` (or `?android:attr/selectableItemBackground`), which are compatible with the project minimum SDK 21.
