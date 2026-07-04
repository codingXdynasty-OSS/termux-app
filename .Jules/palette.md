## 2024-06-25 - Termux UI custom layout components lack default interaction feedback

**Learning:** When reviewing `app/src/main/res/layout/activity_termux.xml`, I found that the `ImageButton` for settings was explicitly setting `android:background="@null"`. This removes all native touch ripple effects and keyboard focus visibility, harming both UX (lack of interaction feedback) and accessibility (lack of focus state).

**Action:** Restore native touch and focus feedback by replacing `@null` backgrounds on interactive elements like `ImageButton` with `?android:attr/selectableItemBackgroundBorderless` (or `?android:attr/selectableItemBackground` if bounds are needed), as it is compatible with the project's minimum SDK and adheres to standard Android framework attributes.
