#!/usr/bin/env bash

set -euo pipefail

DOWNLOADS="$HOME/Downloads"

# Folder targets
IMAGES="$DOWNLOADS/images"
ARCHIVES="$DOWNLOADS/archives"
DOCUMENTS="$DOWNLOADS/documents"
TEXTFILES="$DOWNLOADS/text-files"
AUDIO="$DOWNLOADS/audio"
VIDEO="$DOWNLOADS/video"
SCRIPTS="$DOWNLOADS/scripts"
CONFIGS="$DOWNLOADS/configs"
TORRENTS="$DOWNLOADS/torrents"
OTHER="$DOWNLOADS/other"

mkdir -p \
  "$IMAGES" \
  "$ARCHIVES" \
  "$DOCUMENTS" \
  "$TEXTFILES" \
  "$AUDIO" \
  "$VIDEO" \
  "$SCRIPTS" \
  "$CONFIGS" \
  "$TORRENTS" \
  "$OTHER"

shopt -s nullglob nocaseglob

for file in "$DOWNLOADS"/*; do
  # Skip directories
  [ -f "$file" ] || continue

  filename="$(basename "$file")"

  # Skip this script itself if it's inside Downloads
  [ "$filename" = "organise-downloads.sh" ] && continue

  case "$filename" in
    # Images
    *.jpg|*.jpeg|*.png|*.gif|*.webp|*.svg|*.bmp|*.tiff|*.avif)
      mv -n -- "$file" "$IMAGES/"
      ;;

    # Archives
    *.zip|*.tar|*.gz|*.tgz|*.bz2|*.xz|*.7z|*.rar|*.tar.gz|*.tar.xz|*.tar.bz2)
      mv -n -- "$file" "$ARCHIVES/"
      ;;

    # Documents
    *.pdf|*.doc|*.docx|*.odt|*.ppt|*.pptx|*.xls|*.xlsx|*.epub)
      mv -n -- "$file" "$DOCUMENTS/"
      ;;

    # Text files
    *.txt|*.md|*.rtf|*.log)
      mv -n -- "$file" "$TEXTFILES/"
      ;;

    # Config files
    *.conf|*.cfg|*.ini|*.json|*.yaml|*.yml|*.toml|*.xml)
      mv -n -- "$file" "$CONFIGS/"
      ;;

    # Scripts / code
    *.sh|*.bash|*.fish|*.py|*.js|*.ts|*.html|*.css|*.java|*.c|*.cpp|*.rs|*.go)
      mv -n -- "$file" "$SCRIPTS/"
      ;;

    # Audio
    *.mp3|*.wav|*.flac|*.ogg|*.m4a)
      mv -n -- "$file" "$AUDIO/"
      ;;

    # Video
    *.mp4|*.mkv|*.webm|*.mov|*.avi)
      mv -n -- "$file" "$VIDEO/"
      ;;

    # Torrents
    *.torrent)
      mv -n -- "$file" "$TORRENTS/"
      ;;

    # Everything else
    *)
      mv -n -- "$file" "$OTHER/"
      ;;
  esac
done

echo "Downloads organised."
