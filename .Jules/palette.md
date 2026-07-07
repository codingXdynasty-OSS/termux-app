## 2026-07-07 - Interaction Feedback on ImageButtons
 **Learning:** Termux UI custom layout components (e.g., interactive ImageButtons) sometimes lack default interaction feedback due to explicitly setting `android:background="@null"`.
 **Action:** Replaced with `?android:attr/selectableItemBackgroundBorderless` to restore native touch ripple and keyboard focus visibility.
