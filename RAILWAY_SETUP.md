# Railway Setup Instructions

## Your Configuration Values

Replace the placeholders below with your actual Azure values:

- **AZURE_ENDPOINT**: `https://<your-resource>.openai.azure.com/anthropic/v1/messages`
- **AZURE_API_KEY**: `YOUR_AZURE_API_KEY` (from Azure Portal)
- **SERVICE_API_KEY**: `YOUR_SERVICE_API_KEY` (create a random secret key)
- **AZURE_DEPLOYMENT_NAME**: `claude-sonnet-4-5` (or your deployment name)
- **PORT**: `8080` (optional, Railway sets this automatically)

## Option 1: Set Variables via Railway Dashboard (Easiest)

1. Go to your Railway project dashboard
2. Click on the **Variables** tab
3. Add each variable by clicking **+ New Variable**:

   | Variable Name | Value |
   |--------------|-------|
   | `AZURE_ENDPOINT` | `https://<your-resource>.openai.azure.com/anthropic/v1/messages` |
   | `AZURE_API_KEY` | `YOUR_AZURE_API_KEY` |
   | `SERVICE_API_KEY` | `YOUR_SERVICE_API_KEY` |
   | `AZURE_DEPLOYMENT_NAME` | `claude-sonnet-4-5` |
   | `PORT` | `8080` (optional) |

4. Save all variables
5. Railway will automatically redeploy with the new variables

## Option 2: Set Variables via Railway CLI

### Step 1: Login to Railway
```bash
railway login
```
This will open a browser for authentication.

### Step 2: Link to Your Project
```bash
cd /path/to/your/project
railway link
```
Select your project when prompted.

### Step 3: Set Environment Variables
Run these commands one by one:

```bash
railway variables set AZURE_ENDPOINT="https://<your-resource>.openai.azure.com/anthropic/v1/messages"
railway variables set AZURE_API_KEY="YOUR_AZURE_API_KEY"
railway variables set SERVICE_API_KEY="YOUR_SERVICE_API_KEY"
railway variables set AZURE_DEPLOYMENT_NAME="claude-sonnet-4-5"
railway variables set PORT="8080"
```

### Step 4: Verify Variables
```bash
railway variables
```

### Step 5: Deploy
```bash
railway up
```

Or if connected to GitHub, just push your code:
```bash
git add .
git commit -m "Configure for Sonnet 4.5"
git push
```

## Verify Deployment

After deployment completes:

1. Get your Railway URL from the dashboard (e.g., `https://your-app.up.railway.app`)
2. Test the health endpoint:
   ```bash
   curl https://your-app.up.railway.app/health
   ```
   Should return: `{"status":"ok","timestamp":"...","apiKeyConfigured":true,"port":8080}`

3. Test the root endpoint:
   ```bash
   curl https://your-app.up.railway.app/
   ```
   Should return server information

## Configure Cursor IDE

Once Railway is deployed and working:

1. Open **Cursor Settings** (Cmd/Ctrl + ,)
2. Go to **Models** → **Sonnet 4.5** (or your preferred model)
3. Set **OpenAI Custom API URL** to your Railway URL:
   ```
   https://your-app.up.railway.app
   ```
   ⚠️ **No trailing slash!**

4. Set **OpenAI API Key** to:
   ```
   YOUR_SERVICE_API_KEY
   ```
   (This must match `SERVICE_API_KEY` exactly)

5. Enable **OpenAI API key** toggle
6. Save settings
7. Test by opening a new chat in Cursor

## Troubleshooting

### Variables Not Working
- Check Railway logs in the dashboard
- Verify all variables are set correctly (no extra spaces)
- Ensure variable names are exact (case-sensitive)

### Authentication Errors
- Verify `SERVICE_API_KEY` in Railway matches API key in Cursor exactly
- Check for hidden characters or spaces
- Restart Cursor after changing settings

### Azure API Errors
- Verify `AZURE_ENDPOINT` includes `/anthropic/v1/messages`
- Check `AZURE_API_KEY` is correct
- Verify `AZURE_DEPLOYMENT_NAME` matches your Azure deployment name
- Check Azure deployment is active

### Health Check Fails
- Check Railway logs
- Verify `PORT` is set (Railway usually sets this automatically)
- Ensure Node.js version is >= 18

