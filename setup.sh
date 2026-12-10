#!/usr/bin/env bash
# One-time setup: generates the android/ and ios/ folders, patches them,
# and fetches packages. Run from the project root.
set -euo pipefail

flutter create --org app.inkleaf --project-name inkleaf --platforms android,ios .
python3 tool/configure_platforms.py
flutter pub get
echo
echo "All set. Run:  flutter run"
