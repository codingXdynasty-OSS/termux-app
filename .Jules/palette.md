## 2024-10-24 - Restore Native Touch Ripple on Interactive Elements
**Learning:** Custom layout components (e.g., ImageButtons) in Termux UI that explicitly set `android:background="@null"` lack default interaction feedback (touch ripple) and keyboard focus visibility, which negatively impacts accessibility.
**Action:** Replace `@null` with `?android:attr/selectableItemBackgroundBorderless` (compatible with min SDK 21) on interactive elements to restore native touch ripple and keyboard focus visibility.
