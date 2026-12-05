#!/usr/bin/env bash
# Akademik Teşvik Takip — macOS / Linux başlatıcı
# macOS'ta Finder'dan çift tıklayarak, Linux'ta terminalden çalıştırabilirsiniz.
cd "$(dirname "$0")" || exit 1
if [ ! -x .venv/bin/python ]; then
  echo "İlk kurulum yapılıyor, birkaç dakika sürebilir..."
  python3 -m venv .venv || { echo "python3 bulunamadı. https://www.python.org/downloads/ adresinden kurun."; exit 1; }
  .venv/bin/python -m pip install --upgrade pip
  .venv/bin/python -m pip install -r requirements.txt || { echo "Paketler kurulamadı."; rm -rf .venv; exit 1; }
fi
exec .venv/bin/python main.py
