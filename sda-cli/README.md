# SDA-CLI

The `sda-cli-download.sh` script is a wrapper script around the sda-cli download to restart the download automatically after any error. It will delete the corrupted file and restart the download afterwards.

## Usage

```bash
./sda-cli-download.sh <s3cmd-config> <public-key> <dataset-id> <download-url> <output-directory>
```

The arguments to the script are:

- The downloaded configuration file from <https://login.bp.nbis.se/>
- Your public key generated with <https://bp.nbis.se/datasets/download/downloading-data.html#generate-the-public-and-secret-key>
- The dataset ID you want to download
- The download URL
- The path to store the downloaded data

> This script will generate a log file each time it restarts on a failure.

Example of usage:

```bash
./sda-cli-download.sh ./s3cmd-download.conf ./bp_dataset.pub.pem aa-Dataset-yp9w7h-**** https://download.bp.nbis.se /data/bigpicture-datasets/aa-Dataset-yp9w7h-****
```
