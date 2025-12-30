# Azure Anthropic Proxy for Cursor

Proxy server to connect Cursor IDE with Azure Anthropic API (Claude).

## 🌐 Production URLs

-   **Base URL**: https://cursor-azure-claude-proxy-production.up.railway.app/
-   **Health Check**: https://cursor-azure-claude-proxy-production.up.railway.app/health

## 📋 Endpoints

### Root Endpoint

-   `GET /` - Information about the server and available endpoints

### Health Check

-   `GET /health` - Check server status

### Chat Endpoints

-   `POST /chat/completions` - Main endpoint for Cursor IDE (OpenAI format)
-   `POST /v1/chat/completions` - OpenAI format
-   `POST /v1/messages` - Anthropic native format

## 🚀 Usage

### Configuration in Cursor IDE

1. Open Cursor Settings
2. Find "Model" or "Model Settings" section. Open "Sonnet 4.5"
3. In API Keys section, set OpenAI Custom API URL: `https://cursor-azure-claude-proxy-production.up.railway.app`
4. Set API Key: The value must **exactly match** the `SERVICE_API_KEY` environment variable in the server's `.env` file. Enable OpenAI API key

![Model Configuration in Cursor IDE](screenshot/cursor-model.png)

![Chat Configuration in Cursor IDE](screenshot/cursor-chat.png)

**Important Note**: The API Key in Cursor IDE (`Cursor Settings > Models > API Keys > OpenAI API Key`) must exactly match the value of `SERVICE_API_KEY` in the server's `.env` file. If they don't match, requests will be rejected with an authentication error.

### Example Request

```bash
curl -X POST https://cursor-azure-claude-proxy-production.up.railway.app/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_SERVICE_API_KEY" \
  -d '{
    "model": "claude-sonnet-4-5",
    "messages": [
      {"role": "user", "content": "Hello!"}
    ]
  }'
```

**Note**: Replace `YOUR_SERVICE_API_KEY` with the actual value from the `SERVICE_API_KEY` environment variable.

## ⚙️ Environment Variables

The server requires the following environment variables:

-   `AZURE_ENDPOINT` - Azure Anthropic API endpoint
-   `AZURE_API_KEY` - Azure API key
-   `SERVICE_API_KEY` - Service API key used to authenticate requests from Cursor IDE (must match the API Key in Cursor Settings)
-   `PORT` - Port to run the server (default: 3000)
-   `AZURE_DEPLOYMENT_NAME` - Azure deployment name (default: "claude-sonnet-4-5")

## 📦 Installation

```bash
npm install
npm start
```

## 🔧 Development

```bash
npm run dev
```

## 🚂 Deploy on Railway

### Quick Setup

1. **Create a new project on Railway**
   - Visit [Railway](https://railway.app)
   - Create a new project from GitHub repository or Deploy from GitHub

2. **Configure Environment Variables**
   - Go to the **Variables** tab in your Railway project
   - Add the following environment variables:
     ```
     AZURE_ENDPOINT=https://<resource>.openai.azure.com/anthropic/v1/messages
     AZURE_API_KEY=your-azure-api-key
     SERVICE_API_KEY=your-random-secret-key
     PORT=3000
     AZURE_DEPLOYMENT_NAME=claude-sonnet-4-5
     ```
   - **Note**: `SERVICE_API_KEY` is used to protect your service. Set it to a random string.

   ![Environment Variables Configuration on Railway](screenshot/railway-var.png)

3. **Configure Build Settings**
   - Railway will automatically detect Node.js project

4. **Deploy**
   - Railway will automatically deploy when you push code to GitHub
   - Or click **Deploy** in the Railway dashboard
   - After successful deployment, Railway will provide a public URL

5. **Check Health Check**
   - Visit: `https://your-app.up.railway.app/health`
   - If it returns `{"status":"ok"}`, the server is running successfully

6. **Configure Custom Domain (optional)**
   - Go to **Settings** > **Networking** tab
   - Add custom domain if needed

   ![Custom Domain Configuration on Railway](screenshot/railway-domain.png)

### Deployment Notes

- Railway automatically provides `PORT` via environment variable, but you can still set `PORT=8080` to ensure consistency
- `SERVICE_API_KEY` must exactly match the API Key you configure in Cursor IDE
- Check logs in Railway dashboard if you encounter errors

## 📝 License

MIT

## 🙏 References

This project is inspired by [Cursor-Azure-GPT-5](https://github.com/gabrii/Cursor-Azure-GPT-5) - a service that allows Cursor to use Azure GPT-5 deployments.
