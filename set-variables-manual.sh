#!/bin/bash
# Manual script to set Railway variables
# Run this AFTER: railway link (select your project)
# IMPORTANT: Replace the placeholder values with your actual Azure credentials

echo "🚂 Setting Railway Environment Variables..."
echo "⚠️  Make sure to replace placeholder values with your actual credentials!"
echo ""

railway variables set AZURE_ENDPOINT="https://<your-resource>.openai.azure.com/anthropic/v1/messages"
echo "✅ AZURE_ENDPOINT set"

railway variables set AZURE_API_KEY="YOUR_AZURE_API_KEY"
echo "✅ AZURE_API_KEY set"

railway variables set SERVICE_API_KEY="YOUR_SERVICE_API_KEY"
echo "✅ SERVICE_API_KEY set"

railway variables set AZURE_DEPLOYMENT_NAME="claude-sonnet-4-5"
echo "✅ AZURE_DEPLOYMENT_NAME set"

railway variables set PORT="8080"
echo "✅ PORT set"

echo ""
echo "🎉 All variables set!"
echo ""
echo "📋 Verify with: railway variables"
echo "🚀 Deploy with: railway up (or push to GitHub if connected)"
