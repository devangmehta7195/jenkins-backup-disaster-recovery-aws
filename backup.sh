#!/bin/bash

DATE=$(date +%F-%H-%M)
BACKUP_NAME="jenkins-backup-$DATE.tar.gz"
S3_BUCKET="jenkins-backup-devang-lg-canada-inc"

echo "Starting backup..."

tar -czf /tmp/$BACKUP_NAME /var/lib/jenkins

echo "Uploading to S3..."
aws s3 cp /tmp/$BACKUP_NAME s3://$S3_BUCKET/

rm /tmp/$BACKUP_NAME

echo "Backup completed"
# Project Completed
