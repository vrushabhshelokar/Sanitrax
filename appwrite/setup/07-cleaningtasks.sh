#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="cleaningtasks"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "CleaningTasks"

# =========================
# CLEANING TASKS
# =========================

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key toiletId --size 50 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key assignedTo --size 50 --required false

# task info
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key taskTitle --size 255 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key taskDescription --size 500 --required false

# category
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key category --size 50 --required false

# priority & status
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key priority --size 50 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key status --size 50 --required true

# AI or manual
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key source --size 50 --required false

# time tracking
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key startedAt --required false
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key dueAt --required false
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key completedAt --required false

# link to AI
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key visionLogId --size 50 --required false