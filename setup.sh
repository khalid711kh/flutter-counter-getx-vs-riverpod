#!/usr/bin/env bash
set -e
for p in getx_counter riverpod_counter; do
  (cd "$p" && flutter create . --project-name "$p" --platforms=android,web && flutter pub get)
done
echo "تم التجهيز. للتشغيل: cd getx_counter && flutter run"
