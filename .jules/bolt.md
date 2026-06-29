## 2024-05-18 - [Fast-path for ASCII characters]
**Learning:** ASCII characters account for the vast majority of terminal character processing, and checking their widths dynamically via binary search and conditionals is a measurable performance overhead.
**Action:** Always consider adding a fast-path ucs < 127 check for width calculations to bypass complex logic for the common case.
