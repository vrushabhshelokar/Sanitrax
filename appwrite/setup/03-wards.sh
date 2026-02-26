#!/bin/bash

# Load env
export $(grep -v '^#' ../.env | xargs)

# Configure Appwrite CLI
appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="wards"

# Create Table
appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "Wards"

# Columns
appwrite tables-db create-string-column \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --key name \
  --size 255 \
  --required true

appwrite tables-db create-string-column \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --key city \
  --size 255 \
  --required false

appwrite tables-db create-string-column \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --key zone \
  --size 255 \
  --required false

appwrite tables-db create-string-column \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --key supervisorName \
  --size 255 \
  --required false

appwrite tables-db create-string-column \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --key contact \
  --size 255 \
  --required false
