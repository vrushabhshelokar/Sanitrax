#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="sensorlogs"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "SensorLogs"

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key toiletId --size 50 --required true
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key timestamp --required false
appwrite tables-db create-boolean-column --database-id $DATABASE_ID --table-id $TABLE_ID --key motionDetected --required false
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key waterLevel --required false
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key temperature --required false
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key airQuality --required false
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key humidity --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key eventType --size 100 --required false