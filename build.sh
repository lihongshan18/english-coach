#!/bin/sh
# 由 english_coach.html(Claude 网页版源文件)生成可独立打开的 index.html
cd "$(dirname "$0")"
{ printf '<!doctype html>\n<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">\n'
  sed -n '1,/<\/style>/p' english_coach.html
  printf '</head><body>\n'
  sed -n '/<\/style>/,$p' english_coach.html | sed '1d'
  printf '</body></html>\n'; } > index.html
echo "index.html 已生成"
