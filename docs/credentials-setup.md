# API Credentials Setup Guide

This guide will walk you through setting up all the necessary API credentials and permissions for the n8n job search automation.

## 1. Google Cloud Platform Setup

### Step 1: Create a Google Cloud Project

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Click "Select a project" → "New Project"
3. Enter project name: `n8n-job-search-automation`
4. Click "Create"

### Step 2: Enable Required APIs

Navigate to **APIs & Services** → **Library** and enable these APIs:

#### Google Drive API
1. Search for "Google Drive API"
2. Click on it and press "Enable"

#### Google Sheets API
1. Search for "Google Sheets API"
2. Click on it and press "Enable"

#### Google AI Platform API (for Gemini)
1. Search for "Generative Language API"
2. Click on it and press "Enable"

### Step 3: Set up OAuth Consent Screen

1. Go to **APIs & Services** → **OAuth consent screen**
2. Choose **External** user type
3. Fill in the required information:
   - App name: `n8n Job Search Automation`
   - User support email: Your email
   - Developer contact information: Your email
4. Add scopes:
   - `../auth/drive.readonly` (Google Drive)
   - `../auth/spreadsheets` (Google Sheets)
5. Add test users (your email address)
6. Save and continue

### Step 4: Create OAuth 2.0 Credentials

1. Go to **APIs & Services** → **Credentials**
2. Click **Create Credentials** → **OAuth 2.0 Client IDs**
3. Choose **Web application**
4. Name: `n8n-oauth-client`
5. Add authorized redirect URIs:
   - For n8n Cloud: `https://oauth.n8n.cloud/oauth2/callback`
   - For self-hosted: `https://your-domain.com/rest/oauth2-credential/callback`
   - For local development: `http://localhost:5678/rest/oauth2-credential/callback`
6. Click "Create"
7. Download the JSON file and keep it safe

## 2. Google Gemini API Setup

### Step 1: Get Gemini API Key

1. Go to [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Click "Get API key"
3. Click "Create API key" in new or existing project
4. Copy the API key and keep it safe

### Step 2: Test the API Key

You can test your API key with a simple curl command:

```bash
curl -H "Content-Type: application/json" \
     -d '{"contents":[{"parts":[{"text":"Hello, how are you?"}]}]}' \
     -X POST https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=YOUR_API_KEY
```

## 3. Slack Integration (Optional)

### Step 1: Create Slack App

1. Go to [api.slack.com/apps](https://api.slack.com/apps)
2. Click "Create New App"
3. Choose "From scratch"
4. App name: `n8n-job-alerts`
5. Select your workspace

### Step 2: Configure OAuth & Permissions

1. Go to **OAuth & Permissions**
2. Add these scopes:
   - `chat:write`
   - `chat:write.public`
3. Click "Install to Workspace"
4. Copy the **Bot User OAuth Token**

### Step 3: Create Slack Channel

1. In your Slack workspace, create a new channel called `#job-alerts`
2. Invite your bot to the channel

## 4. LinkedIn Considerations

**Important:** LinkedIn's Terms of Service restrict automated scraping. Consider these alternatives:

### Option 1: Use LinkedIn API (Recommended)
1. Apply for LinkedIn API access
2. Use official endpoints for job search
3. Respect rate limits and terms

### Option 2: Use Job Aggregator APIs
- [Indeed API](https://ads.indeed.com/jobroll/xmlfeed)
- [Glassdoor API](https://www.glassdoor.com/developer/index.htm)
- [AngelList API](https://angel.co/api)

### Option 3: Use Scraping Services
- [Apify LinkedIn Scraper](https://apify.com/dtrungtin/linkedin-jobs-scraper)
- [ScrapingBee](https://www.scrapingbee.com/)
- [Bright Data](https://brightdata.com/)

## 5. n8n Credentials Configuration

### In n8n, add these credentials:

#### Google Drive OAuth2
1. Go to **Credentials** in n8n
2. Add **Google Drive OAuth2**
3. Use the OAuth client ID and secret from Step 4
4. Complete the OAuth flow

#### Google Sheets OAuth2
1. Add **Google Sheets OAuth2**
2. Use the same OAuth client ID and secret
3. Complete the OAuth flow

#### Gemini API
1. Add **Google Gemini**
2. Enter your API key from Step 2

#### Slack OAuth2 (Optional)
1. Add **Slack OAuth2**
2. Use the bot token from Step 3

## 6. File Setup

### Upload Resume to Google Drive

1. Upload your resume PDF to Google Drive
2. Right-click → Share → Anyone with the link can view
3. Copy the file ID from the URL

### Create Google Sheet

1. Create a new Google Sheet
2. Create two tabs: "Filter" and "Result"
3. Copy the template from `templates/google-sheets-template.csv`
4. Fill in your search criteria
5. Copy the sheet ID from the URL

## 7. Security Best Practices

### API Key Security
- Never commit API keys to version control
- Use environment variables for sensitive data
- Rotate keys regularly
- Monitor API usage

### OAuth Security
- Use HTTPS in production
- Validate redirect URIs
- Implement proper scoping
- Monitor OAuth usage

### Data Privacy
- Be mindful of resume data in AI processing
- Consider data retention policies
- Implement proper access controls
- Review privacy implications

## 8. Testing Your Setup

### Test Google APIs
```bash
# Test Google Drive API
curl -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
     "https://www.googleapis.com/drive/v3/files"

# Test Google Sheets API
curl -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
     "https://sheets.googleapis.com/v4/spreadsheets/YOUR_SHEET_ID"
```

### Test Gemini API
```bash
curl -H "Content-Type: application/json" \
     -d '{"contents":[{"parts":[{"text":"Test message"}]}]}' \
     -X POST https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=YOUR_API_KEY
```

## 9. Troubleshooting

### Common Issues

#### OAuth Redirect URI Mismatch
- Ensure redirect URIs exactly match n8n configuration
- Check for trailing slashes
- Verify HTTPS vs HTTP

#### API Quota Exceeded
- Check Google Cloud Console quotas
- Implement rate limiting
- Consider upgrading quotas

#### Permission Denied
- Verify API scopes are correct
- Check OAuth consent screen configuration
- Ensure test users are added

#### Resume Parsing Issues
- Ensure resume is in PDF format
- Check file permissions
- Verify Google Drive API access

### Getting Help

- [n8n Community](https://community.n8n.io/)
- [Google Cloud Support](https://cloud.google.com/support)
- [Slack API Support](https://api.slack.com/support)
- [Gemini API Documentation](https://ai.google.dev/docs)

## 10. Cost Considerations

### Google APIs
- Google Drive API: Free tier available
- Google Sheets API: Free tier available
- Gemini API: Free tier available, paid tiers for higher usage

### n8n
- n8n Cloud: Free tier available
- Self-hosted: Free with your own infrastructure

### Third-party Services
- Scraping services: Usually paid
- Job APIs: Varies by provider
- Slack: Free for basic usage

Monitor your usage in Google Cloud Console to avoid unexpected charges.
