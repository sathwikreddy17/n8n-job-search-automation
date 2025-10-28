# Quick Start Guide

Get your job search automation up and running in 15 minutes! ⚡

## Prerequisites Checklist

Before you begin, make sure you have:
- [ ] Google account
- [ ] n8n account (cloud or self-hosted)
- [ ] Resume in PDF format
- [ ] 15 minutes of time

## Step 1: Set Up Google Cloud (5 min)

### Enable APIs
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create new project: "n8n-job-search"
3. Enable these APIs:
   - Google Drive API
   - Google Sheets API
   - Generative Language API (Gemini)

### Get API Keys
1. **Gemini API Key**:
   - Visit [Google AI Studio](https://makersuite.google.com/app/apikey)
   - Click "Create API key"
   - Copy and save it

2. **OAuth Credentials**:
   - Go to "APIs & Services" → "Credentials"
   - Create OAuth 2.0 Client ID
   - Add redirect URI: `http://localhost:5678/rest/oauth2-credential/callback`
   - Download credentials

## Step 2: Prepare Your Files (3 min)

### Upload Resume
1. Upload your resume PDF to Google Drive
2. Right-click → Share → "Anyone with link can view"
3. Copy the file ID from URL: `drive.google.com/file/d/{FILE_ID}/view`

### Create Google Sheet
1. Copy this template: [Google Sheets Template](https://docs.google.com/spreadsheets/d/1aDVI2OcvZVz4gYSzKLRvvXhSix1ojojmAM4oUZEAbhU)
2. Create two tabs: "Filter" and "Result"
3. In Filter tab, add your job search criteria
4. Copy the sheet ID from URL

## Step 3: Set Up n8n (5 min)

### Import Workflow
1. Open n8n
2. Go to Workflows → Import from File
3. Select `workflows/job-search-workflow.json`

### Configure Credentials

**Google Sheets OAuth2**:
- Add credential → Google Sheets OAuth2
- Use your OAuth Client ID and Secret
- Complete authentication flow

**Google Drive OAuth2**:
- Add credential → Google Drive OAuth2
- Use same OAuth credentials
- Complete authentication flow

**Google Gemini API**:
- Add credential → Google Gemini
- Paste your API key

### Update Node Parameters

1. **Read Job Filters** node:
   - Document: Select your Google Sheet
   - Sheet: "Filter"

2. **Download file** node:
   - File ID: Your resume file ID

3. **Save to Google Sheet** node:
   - Document: Your Google Sheet
   - Sheet: "Result"
   - Column to match on: "url"

## Step 4: Test Run (2 min)

1. Click "Execute Workflow"
2. Check each node for green checkmarks ✅
3. Verify data appears in Result sheet

## Step 5: Activate (30 seconds)

1. Toggle "Active" at top right
2. Workflow will now run daily at 5 PM

## Troubleshooting

### Common Issues

**"Sheet not found"**
- Verify sheet ID is correct
- Check OAuth permissions

**"No data saved"**
- Lower fit score threshold to 5 (for testing)
- Check Filter node output

**"API quota exceeded"**
- Wait for quota reset (daily)
- Reduce number of jobs processed

## Next Steps

1. Review [Full Documentation](README.md)
2. Customize AI prompts in workflow
3. Adjust job search criteria
4. Monitor Google Sheets for matches

## Support

- 📖 [Full Setup Guide](docs/credentials-setup.md)
- 🔧 [Troubleshooting Guide](docs/TROUBLESHOOTING.md)
- 💬 [n8n Community](https://community.n8n.io)

---

**Estimated Total Time**: 15 minutes
**Difficulty**: Beginner-friendly

Good luck with your job search! 🚀
