#!/bin/bash

# Load env
export $(grep -v '^#' ../.env | xargs)

# Configure Appwrite CLI
appwrite client --endpoint $APPWRITE_ENDPOINT
appwrite client --project-id $APPWRITE_PROJECT_ID
appwrite client --key $APPWRITE_API_KEY

appwrite databases create \
  --database-id $DATABASE_ID \
  --name "Sanitrax Database"