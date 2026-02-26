#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="cleaners"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "Cleaners"

# =========================
# CLEANERS
# =========================

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key name --size 255 --required true

# auth reference
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key userId --size 50 --required true

# ward assignment
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key wardId --size 50 --required true

# contact
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key email --size 255 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key phone --size 20 --required false

# live workload
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key activeTasks --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key completedTasksToday --required false

# availability
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key status --size 50 --required false
# values: available | busy | off-duty

# performance
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key averageRating --required false

# last activity
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key lastActiveAt --required false

