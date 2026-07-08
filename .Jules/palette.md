## 2024-07-09 - Missing interaction feedback on ImageButtons
**Learning:** Termux UI components sometimes disable default interaction feedback by explicitly setting `android:background="@null"`.
**Action:** Replace `android:background="@null"` with `?android:attr/selectableItemBackgroundBorderless` to restore native touch ripple and keyboard focus visibility for better accessibility and UX.
