#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="feedbacks"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "Feedbacks"

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key toiletId --size 50 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key type --size 50 --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key description --size 1000 --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key imageUrl --size 500 --required false

# ratings
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key rating_overall --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key rating_basicCleaning --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key rating_toiletSeat --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key rating_urinalWash --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key rating_waterTank --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key rating_floor --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key rating_odour --required false

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key priority --size 50 --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key status --size 50 --required false
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key createdAt --required false