#!/bin/bash
# Sayap Angkasa — peluncur game
# Klik dua kali file ini untuk menjalankan game di browser.
cd "$(dirname "$0")"
PORT=8765

# Bila server sudah jalan, langsung buka browser saja
if lsof -i :$PORT >/dev/null 2>&1; then
  open "http://localhost:$PORT"
  exit 0
fi

( sleep 1; open "http://localhost:$PORT" ) &
echo "════════════════════════════════════════════════"
echo "  🕊️  Sayap Angkasa berjalan di http://localhost:$PORT"
echo "  Biarkan jendela Terminal ini terbuka selama bermain."
echo "  Tekan Ctrl+C untuk berhenti."
echo "════════════════════════════════════════════════"
python3 -m http.server $PORT
