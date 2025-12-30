#!/bin/bash

# Railway Setup Script for Claude Sonnet 4.5 Proxy
# This script helps set environment variables in Railway
# IMPORTANT: Replace the placeholder values with your actual Azure credentials

echo "🚂 Railway Environment Variables Setup"
echo "========================================"
echo ""

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null; then
    echo "❌ Railway CLI not found. Installing..."
    npm install -g @railway/cli
fi

# Check if logged in
echo "🔐 Checking Railway authentication..."
if ! railway whoami &> /dev/null; then
    echo "⚠️  Not logged in. Please run: railway login"
    echo "   Then run this script again."
    exit 1
fi

echo "✅ Logged in to Railway"
echo ""

# Set environment variables
echo "📝 Setting environment variables..."
echo "⚠️  Make sure to replace placeholder values with your actual credentials!"
echo ""

railway variables set AZURE_ENDPOINT="https://<your-resource>.openai.azure.com/anthropic/v1/messages"
railway variables set AZURE_API_KEY="YOUR_AZURE_API_KEY"
railway variables set SERVICE_API_KEY="YOUR_SERVICE_API_KEY"
railway variables set AZURE_DEPLOYMENT_NAME="claude-sonnet-4-5"
railway variables set PORT="8080"

echo ""
echo "✅ Environment variables set!"
echo ""
echo "📋 Verify variables:"
railway variables

echo ""
echo "🚀 To deploy:"
echo "   railway up"
echo ""
echo "🔍 To check health:"
echo "   curl https://your-app.up.railway.app/health"
echo ""
