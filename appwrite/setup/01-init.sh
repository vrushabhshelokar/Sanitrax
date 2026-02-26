#!/bin/bash

# Install CLI (if not installed)
# npm install -g appwrite-cli

# Verify
appwrite -v

# Login
appwrite login

# Initialize project
appwrite init project

# Load env variables
export $(grep -v '^#' ../.env | xargs)

# Set endpoint (replace region if needed)
appwrite client --endpoint $APPWRITE_ENDPOINT

appwrite client --self-signed false