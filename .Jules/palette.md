## 2024-05-18 - Added Placeholder to Terminal Text Input
**Learning:** For `EditText` inputs embedded in toolbars, using `tools:ignore="LabelFor"` is common but poor for UX. Providing an explicit `android:hint` acts as both an accessible label and a visual guide.
**Action:** Always favor `android:hint` combined with standard screen reader descriptions over simply silencing layout warnings for inputs.
