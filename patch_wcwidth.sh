#!/bin/bash
patch -p0 << 'PATCH'
--- terminal-emulator/src/main/java/com/termux/terminal/WcWidth.java
+++ terminal-emulator/src/main/java/com/termux/terminal/WcWidth.java
@@ -512,6 +512,13 @@

     /** Return the terminal display width of a code point: 0, 1 || 2. */
     public static int width(int ucs) {
+        // ⚡ Bolt: Fast path for ASCII characters.
+        // ASCII printable characters (32-126) have width 1.
+        // ASCII control characters (0-31, 127) have width 0.
+        if (ucs <= 127) {
+            return (ucs >= 32 && ucs < 127) ? 1 : 0;
+        }
+
         if (ucs == 0 ||
             ucs == 0x034F ||
             (0x200B <= ucs && ucs <= 0x200F) ||
PATCH
