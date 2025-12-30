# Railway Deployment Guide for Claude Sonnet 4.5

## ✅ Pre-Deployment Checklist

### Required Environment Variables in Railway

Make sure you have these environment variables set in your Railway project:

1. **AZURE_ENDPOINT**
   - Format: `https://<your-resource-name>.openai.azure.com/anthropic/v1/messages`
   - Example: `https://myresource.openai.azure.com/anthropic/v1/messages`
   - ⚠️ **Important**: Must include `/anthropic/v1/messages` at the end

2. **AZURE_API_KEY**
   - Your Azure API key from Azure Portal
   - Found in: Azure Portal → Your Resource → Keys and Endpoint

3. **SERVICE_API_KEY**
   - A random secret key you create (e.g., use a password generator)
   - This must **exactly match** the API key you'll set in Cursor IDE
   - Example: `sk-railway-proxy-abc123xyz789`
   - ⚠️ **Critical**: Save this value - you'll need it for Cursor configuration

4. **AZURE_DEPLOYMENT_NAME** (Optional)
   - Your Azure deployment name for Sonnet 4.5
   - Default: `claude-sonnet-4-5`
   - Only set this if your Azure deployment has a different name

5. **PORT** (Optional)
   - Railway automatically sets this, but you can override
   - Default: `8080` or Railway's assigned port

## 🚀 Deployment Steps

### Step 1: Verify Environment Variables

1. Go to your Railway project: https://railway.com/project/457eef10-b3ac-478b-a63f-b86b004e7e92
2. Click on **Variables** tab
3. Verify all required variables are set:
   - ✅ `AZURE_ENDPOINT`
   - ✅ `AZURE_API_KEY`
   - ✅ `SERVICE_API_KEY`
   - ✅ `AZURE_DEPLOYMENT_NAME` (if different from default)

### Step 2: Deploy to Railway

**Option A: Deploy from GitHub (Recommended)**
1. Push your code to GitHub
2. In Railway, connect your GitHub repository
3. Railway will automatically deploy on push

**Option B: Deploy from Local**
1. Install Railway CLI: `npm i -g @railway/cli`
2. Login: `railway login`
3. Link project: `railway link`
4. Deploy: `railway up`

### Step 3: Verify Deployment

1. Wait for deployment to complete (check Railway dashboard)
2. Get your Railway URL (e.g., `https://your-app.up.railway.app`)
3. Test health check:
   ```bash
   curl https://your-app.up.railway.app/health
   ```
   Should return: `{"status":"ok","timestamp":"...","apiKeyConfigured":true,"port":8080}`

### Step 4: Configure Cursor IDE

1. Open **Cursor Settings** (Cmd/Ctrl + ,)
2. Go to **Models** or **Model Settings**
3. Select **Sonnet 4.5** (or the model you want to use)
4. Set **OpenAI Custom API URL** to your Railway URL:
   ```
   https://your-app.up.railway.app
   ```
   ⚠️ **Important**: No trailing slash!

5. Set **OpenAI API Key** to the **exact same value** as `SERVICE_API_KEY` from Railway
6. Enable **OpenAI API key** toggle

### Step 5: Test in Cursor

1. Open a new chat in Cursor
2. Try asking a question
3. Check Railway logs if there are any issues

## 🔍 Troubleshooting

### Health Check Fails
- Check Railway logs for errors
- Verify `PORT` environment variable
- Ensure Node.js version is >= 18

### Authentication Errors in Cursor
- Verify `SERVICE_API_KEY` in Railway matches API key in Cursor exactly
- Check for extra spaces or newlines
- Restart Cursor after changing settings

### Azure API Errors
- Verify `AZURE_ENDPOINT` format is correct
- Check `AZURE_API_KEY` is valid
- Verify `AZURE_DEPLOYMENT_NAME` matches your Azure deployment
- Check Azure deployment is active and has quota

### Model Not Found
- Verify your Azure deployment name matches `AZURE_DEPLOYMENT_NAME`
- Check Azure Portal to confirm deployment exists
- Ensure deployment is for Claude Sonnet 4.5

## 📝 Notes

- The proxy transforms OpenAI format requests to Anthropic format
- Streaming is supported
- The service handles authentication between Cursor and Azure
- All requests are logged in Railway for debugging

