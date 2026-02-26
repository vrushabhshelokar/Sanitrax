#!/bin/bash

export $(grep -v '^#' ../.env | xargs)

appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

DATABASE_ID=$DATABASE_ID
TABLE_ID="toilets"

appwrite tables-db create-table \
  --database-id $DATABASE_ID \
  --table-id $TABLE_ID \
  --name "Toilets"

# =========================
# TOILETS
# =========================

# Basic info
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key name --size 255 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key area --size 255 --required true
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key location --size 500 --required false
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key lat --required false
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key lng --required false

appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key operationalStatus --size 100 --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key toiletType --size 100 --required false
appwrite tables-db create-boolean-column --database-id $DATABASE_ID --table-id $TABLE_ID --key caretakerPresent --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key openingHours --size 255 --required false

# Capacity
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key seatsMale --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key seatsFemale --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key urinals --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key washBasins --required false

# Utilities
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key waterSource --size 100 --required false
appwrite tables-db create-boolean-column --database-id $DATABASE_ID --table-id $TABLE_ID --key electricityAvailable --required false
appwrite tables-db create-boolean-column --database-id $DATABASE_ID --table-id $TABLE_ID --key ventilationAvailable --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key waterTankCapacity --required false

# Live telemetry
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key waterLevel --required false
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key lastCleanedAt --required false
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key lastUsageAt --required false
appwrite tables-db create-integer-column --database-id $DATABASE_ID --table-id $TABLE_ID --key usageCountToday --required false

# AI intelligence
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key cleanlinessScore --required false
appwrite tables-db create-datetime-column --database-id $DATABASE_ID --table-id $TABLE_ID --key nextCleaningDueAt --required false
appwrite tables-db create-string-column --database-id $DATABASE_ID --table-id $TABLE_ID --key currentPriority --size 50 --required false

# citizen feedback
appwrite tables-db create-float-column --database-id $DATABASE_ID --table-id $TABLE_ID --key averageRating --required false