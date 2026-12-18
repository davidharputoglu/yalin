#!/bin/sh
# Lanceur Flatpak de Yalın : le bundle Flutter charge ses bibliothèques
# depuis /app/opt/yalin/lib (libflutter_linux_gtk.so, libsqlite3.so).
export LD_LIBRARY_PATH="/app/opt/yalin/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec /app/opt/yalin/yalin "$@"
