## 2024-05-24 - [Terminal Toolbar Hint]
**Learning:** The terminal toolbar text input previously used `tools:ignore="LabelFor"` to silence accessibility warnings, which hid an opportunity for both a visual placeholder and screen reader context.
**Action:** When finding `tools:ignore="LabelFor"`, don't just remove it. Add a proper `android:hint` or `android:labelFor` relationship to improve the UX and accessibility.
