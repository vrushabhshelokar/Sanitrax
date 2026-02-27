#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="photoproofs"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "PhotoProofs"

# =========================
# PHOTO PROOFS
# =========================

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key taskId --size 50 --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key toiletId --size 50 --required true

# images (stored in appwrite storage)
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key beforeImageUrl --size 5000 --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key afterImageUrl --size 5000 --required false

# uploader
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key uploadedBy --size 50 --required true

# AI linkage
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key visionLogId --size 50 --required false

# timestamps
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key uploadedAt --required true