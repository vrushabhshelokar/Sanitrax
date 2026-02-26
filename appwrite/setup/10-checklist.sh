#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="checklisttemplates"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "ChecklistTemplates"

#=========================
# CHECKLIST TEMPLATES
# =========================

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key className --size 100 --required true

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key taskTitle --size 255 --required true

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key taskDescription --size 500 --required false

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key defaultPriority --size 50 --required true

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key category --size 50 --required false