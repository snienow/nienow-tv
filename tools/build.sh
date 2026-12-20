#!/bin/sh
# Make the Pages copy from the one source file: add the manifest link and service worker.
set -e
src="$1"; out="$2"
sed -e 's#<meta name="theme-color" content="\#2b2d31">#&\n<link rel="manifest" href="manifest.webmanifest">#' \
    -e 's#</body>#<script>if("serviceWorker" in navigator)navigator.serviceWorker.register("sw.js").catch(()=>{})</script>\n</body>#' "$src" > "$out"
grep -c 'rel="manifest"' "$out"; grep -c 'serviceWorker' "$out"
