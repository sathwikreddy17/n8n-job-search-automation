# n8n Job Search Automation

An automated job search workflow that finds relevant job postings, scores them against your resume using AI, generates personalized cover letters, and organizes everything in a Google Sheet.

## 🚀 Features

- **Automated Job Discovery**: Scrapes job postings from LinkedIn based on your criteria
- **AI-Powered Job Scoring**: Uses Google Gemini to analyze job fit against your resume
- **Personalized Cover Letters**: Generates tailored cover letters for each position
- **Google Sheets Integration**: Organizes results in a structured spreadsheet
- **Smart Filtering**: Prioritizes high-fit opportunities
- **Slack Notifications**: Alerts you about the best opportunities
- **Daily Automation**: Runs automatically every day at 5 PM

## 📁 Project Structure

```
n8n-job-search-automation/
├── workflows/
│   └── job-search-workflow.json          # Main n8n workflow
├── templates/
│   ├── google-sheets-template.csv        # Google Sheets template (Filter tab)
│   ├── result-sheet-template.csv         # Results sheet template
│   ├── google-sheets-setup.md            # Google Sheets setup guide
│   └── ai-prompts.md                     # AI prompt templates
├── docs/
│   ├── credentials-setup.md              # API credentials setup guide
│   ├── final-configuration-guide.md      # Final configuration checklist
│   ├── TROUBLESHOOTING.md                # Common issues and solutions
│   └── WORKFLOW_EXPORT_GUIDE.md          # How to export/import workflows
├── scripts/
│   ├── export-workflow.sh                # Export workflow from n8n to file
│   ├── import-workflow.sh                # Import workflow file to n8n
│   └── validate-workflow.sh              # Validate workflow JSON
├── .env.example                          # Environment variables template
├── .gitignore                            # Git ignore rules
├── CONTRIBUTING.md                       # Contributing guidelines
├── QUICK_START.md                        # Quick start guide
├── GITHUB_SETUP.md                       # GitHub repository setup
└── README.md                             # This file
```

## 🛠️ Quick Setup

### Prerequisites

- [n8n Cloud account](https://n8n.cloud/) or self-hosted n8n
- Google account with access to Google Cloud Platform
- Resume in PDF format
- Slack workspace (optional, for notifications)

### 1. Set Up Google Cloud APIs

Follow the detailed guide in [docs/credentials-setup.md](docs/credentials-setup.md) to:
- Create a Google Cloud project
- Enable required APIs (Drive, Sheets, Gemini)
- Set up OAuth credentials
- Get your Gemini API key

### 2. Prepare Your Files

1. **Upload Resume**: Upload your resume PDF to Google Drive and get the file ID
2. **Create Google Sheet**: Create a new Google Sheet with "Filter" and "Result" tabs
3. **Configure Search Criteria**: Use the template in `templates/google-sheets-template.csv`

### 3. Import Workflow to n8n

1. Open your n8n instance
2. Go to the workflow editor
3. Click the three-dots menu → Import → File
4. Select `workflows/job-search-workflow.json`
5. Configure the credentials (see [credentials-setup.md](docs/credentials-setup.md))

### 4. Configure the Workflow

Update these values in the workflow:
- **Google Sheet ID**: Your Google Sheet ID
- **Resume File ID**: Your resume file ID from Google Drive
- **Search Criteria**: Update the Filter sheet with your preferences

### 5. Test and Activate

1. Run the workflow manually to test
2. Check the Google Sheet for results
3. Activate the workflow for daily automation

## 📊 How It Works

### Workflow Steps

1. **Daily Trigger**: Runs every day at 5 PM
2. **Read Filters**: Gets search criteria from Google Sheet
3. **Download Resume**: Fetches your resume from Google Drive
4. **Scrape Jobs**: Searches LinkedIn for relevant positions
5. **Extract Details**: Parses job information from listings
6. **AI Analysis**: Uses Gemini to score jobs against your resume
7. **Filter Results**: Prioritizes high-fit opportunities
8. **Save to Sheet**: Stores results in Google Sheet
9. **Notify Slack**: Sends alerts for high-priority jobs

### Job Scoring Algorithm

The AI analyzes jobs based on:
- **Technical Skills Match** (40%)
- **Experience Level Alignment** (25%)
- **Industry/Domain Relevance** (20%)
- **Soft Skills and Cultural Fit** (15%)

### Priority Levels

- **High Priority** (7-10): Excellent match, immediate attention
- **Medium Priority** (5-6): Good match, worth considering
- **Low Priority** (1-4): Poor match, skip unless interested

## 🔧 Customization

### Search Criteria

Edit the Filter sheet to customize:
- **Keywords**: Job titles and skills to search for
- **Location**: Cities or regions
- **Experience Level**: Entry to Principal levels
- **Remote Options**: On-site, Remote, or Hybrid
- **Job Type**: Full-time, Contract, or Part-time
- **Easy Apply**: Filter for Easy Apply jobs only

### AI Prompts

Customize the AI analysis by editing prompts in `templates/ai-prompts.md`:
- Adjust scoring weights
- Modify cover letter templates
- Add industry-specific criteria

### Notification Settings

Configure Slack notifications:
- Change channel name
- Modify message format
- Adjust notification frequency

## 📋 Google Sheets Template

### Filter Tab

| Column | Description | Example |
|--------|-------------|---------|
| Keywords | Job titles/skills | "Python Developer OR Software Engineer" |
| Location | Cities/regions | "San Francisco OR Remote" |
| Experience Level | 1=Entry, 2=Associate, 3=Mid, 4=Senior, 5=Lead | "3 OR 4" |
| Remote Option | 1=On-site, 2=Remote, 3=Hybrid | "2 OR 3" |
| Job Type | F=Full-time, C=Contract, P=Part-time | "F" |
| Easy Apply | true/false | "true" |
| Sheet ID | Your Google Sheet ID | "1ABC123..." |
| Resume File ID | Your resume file ID | "1XYZ789..." |

### Result Tab

| Column | Description |
|--------|-------------|
| Timestamp | When the job was processed |
| Title | Job title |
| Company | Company name |
| Fit Score | AI-generated score (1-10) |
| Matching Skills | Skills that match your resume |
| Misalignments | Areas where you don't match |
| Status | Priority level |
| URL | Link to job posting |
| Cover Letter | AI-generated cover letter draft |

## 🔒 Security & Privacy

### Data Protection
- Resume data is processed securely through Google APIs
- No data is stored permanently in n8n
- All API keys should be kept secure

### LinkedIn Compliance
- Respects LinkedIn's Terms of Service
- Uses reasonable rate limits
- Consider using official APIs for production use

### Best Practices
- Rotate API keys regularly
- Monitor API usage
- Use environment variables for sensitive data
- Review privacy implications

## 🚨 Troubleshooting

### Common Issues

#### OAuth Authentication Errors
- Verify redirect URIs match exactly
- Check OAuth consent screen configuration
- Ensure test users are added

#### API Quota Exceeded
- Monitor usage in Google Cloud Console
- Implement rate limiting
- Consider upgrading quotas

#### Resume Parsing Issues
- Ensure resume is in PDF format
- Check file permissions in Google Drive
- Verify Google Drive API access

#### Job Scraping Issues
- LinkedIn may block automated access
- Consider using official APIs
- Implement proper rate limiting

### Getting Help

- [n8n Community](https://community.n8n.io/)
- [Google Cloud Support](https://cloud.google.com/support)
- [Gemini API Documentation](https://ai.google.dev/docs)

## 💰 Cost Considerations

### Free Tiers Available
- Google Drive API: 1,000 requests/day
- Google Sheets API: 100 requests/100 seconds
- Gemini API: 15 requests/minute
- n8n Cloud: 2,000 executions/month

### Paid Tiers
- Google APIs: Pay-per-use beyond free limits
- n8n Cloud: $20/month for higher limits
- Third-party services: Varies by provider

## 📈 Monitoring & Analytics

### Google Cloud Console
- Monitor API usage and quotas
- Set up billing alerts
- Track error rates

### n8n Execution History
- View workflow execution logs
- Monitor success/failure rates
- Debug issues with execution details

### Google Sheets
- Track job application progress
- Analyze fit scores over time
- Monitor market trends

## 🔄 Maintenance

### Regular Tasks
- Update search criteria monthly
- Review and refine AI prompts
- Monitor API usage and costs
- Update resume as needed

### Scaling Considerations
- Implement rate limiting for high-volume usage
- Consider using job aggregator APIs
- Set up proper error handling and retries
- Monitor for changes in target websites

## 📝 License

This project is provided as-is for educational and personal use. Please ensure compliance with all applicable terms of service and regulations when using this automation.

## 🤝 Contributing

Feel free to submit issues, feature requests, or pull requests to improve this automation.

## ⚠️ Disclaimer

This automation is for educational purposes. Users are responsible for ensuring compliance with all applicable terms of service, including LinkedIn's Terms of Service. Always respect website policies and implement appropriate rate limiting.
