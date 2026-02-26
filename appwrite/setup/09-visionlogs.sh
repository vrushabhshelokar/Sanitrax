#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="sanitrax_vision_logs"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "SanitraxVisionLogs"

# =========================
# SANITRAX VISION LOGS
# =========================

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key toiletId --size 50 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key photoProofId --size 50 --required false

# image reference
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key imageUrl --size 500 --required true

# category (floor, urinal, basin etc)
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key category --size 50 --required true

# detected classes (CSV for simplicity)
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key detectedClasses --size 1000 --required false

# AI scores
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key cleanlinessScore --required false
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key severityScore --required false

# severity label
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key severityLevel --size 50 --required false

# model info
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key modelVersion --size 100 --required false

# timestamp
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key createdAt --required true