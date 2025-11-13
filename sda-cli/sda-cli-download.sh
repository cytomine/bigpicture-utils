#!/bin/bash
set -euo pipefail

# Usage info
if [ "$#" -ne 5 ]; then
    echo "Usage: $0 <config_path> <pubkey_path> <dataset_id> <url> <outdir>"
    echo "Example: $0 ./s3cmd-download.conf ./dataset.pub.pem aa-Dataset-wq3w5p-wq3w5p https://download.bp.nbis.se /data/bigpicture-datasets/aa-Dataset-wq3w5p-wq3w5p"
    exit 1
fi

CONFIG="$1"
PUBKEY="$2"
DATASET_ID="$3"
URL="$4"
OUTDIR="$5"

# Use an array to store the command
DOWNLOAD_CMD=(
    ./sda-cli
    -config "$CONFIG"
    download
    -pubkey "$PUBKEY"
    -dataset-id "$DATASET_ID"
    -url "$URL"
    -outdir "$OUTDIR"
    -dataset
    -continue
)

while true; do
    echo "Starting download..."
    LOG="$(pwd)/$(date +'%Y-%m-%d_%H-%M-%S').log"
    
    if "${DOWNLOAD_CMD[@]}" >> "$LOG" 2>&1; then
        echo "Download completed successfully!"
        break
    else
        if tail -n 1 "$LOG" | grep -q "server returned status 500"; then
            FILE=$(grep -oE "${OUTDIR}/[^ ]+\.c4gh" "$LOG" | tail -n 1)
            if [ -n "$FILE" ]; then
                echo "Removing corrupted file: $FILE"
                rm -f "$FILE"
            else
                echo "Could not determine file to delete for 500 error."
            fi
        else
            echo "Non-500 error detected — retrying without deleting."
        fi
        echo "Restarting download..."
        sleep 2
    fi
done
