#!/bin/bash
# Quick script to set Railway environment variables
# Run: railway login (first time), then: bash set-railway-vars.sh
# IMPORTANT: Replace the placeholder values with your actual Azure credentials

echo "Setting Railway environment variables..."
echo "⚠️  Make sure to replace placeholder values with your actual credentials!"

railway variables set AZURE_ENDPOINT="https://<your-resource>.openai.azure.com/anthropic/v1/messages"
railway variables set AZURE_API_KEY="YOUR_AZURE_API_KEY"
railway variables set SERVICE_API_KEY="YOUR_SERVICE_API_KEY"
railway variables set AZURE_DEPLOYMENT_NAME="claude-sonnet-4-5"
railway variables set PORT="8080"

echo ""
echo "✅ Variables set! Verify with: railway variables"
