#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="supervisors"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "Supervisors"

# =========================
# SUPERVISORS
# =========================

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key name --size 255 --required true

# auth
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key userId --size 50 --required true

# ward
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key wardId --size 50 --required true

# contact
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key email --size 255 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key phone --size 20 --required false

# metrics
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key toiletsManaged --required false
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key wardAverageScore --required false
