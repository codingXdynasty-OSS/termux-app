#!/bin/bash
patch -p0 << 'PATCH'
--- terminal-emulator/src/main/java/com/termux/terminal/TerminalRow.java
+++ terminal-emulator/src/main/java/com/termux/terminal/TerminalRow.java
@@ -91,6 +91,10 @@
     public int findStartOfColumn(int column) {
         if (column == mColumns) return getSpaceUsed();

+        // ⚡ Bolt: Fast path for rows without wide/surrogate/combining characters.
+        // In this case, each terminal column exactly corresponds to one Java char.
+        if (!mHasNonOneWidthOrSurrogateChars) return column;
+
         int currentColumn = 0;
         int currentCharIndex = 0;
         while (true) { // 0<2 1 < 2
PATCH
