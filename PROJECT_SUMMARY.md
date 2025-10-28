# Project Summary & Documentation Index

## Overview

This is an automated job search system built with n8n that:
1. Searches for jobs on LinkedIn based on your criteria
2. Analyzes each job against your resume using AI (Google Gemini)
3. Scores jobs from 1-10 on how well they match your skills
4. Generates personalized cover letters
5. Saves high-priority jobs (score ≥ 7) to Google Sheets
6. Runs automatically every day at 5 PM

## Current Status

✅ **Workflow Structure**: Complete and tested
✅ **Google Sheets Integration**: Configured
✅ **AI Analysis**: Using Gemini 1.5 Flash
✅ **Filtering**: High-priority jobs (score ≥ 7)
✅ **Data Saving**: Append or update based on URL

### Recent Fixes
- Fixed "Sheet with ID Result not found" error
- Corrected document and sheet field configurations
- Set "Column to match on" to `url` to prevent duplicates
- Changed mapping mode to "Map Automatically"

## Quick Links

### 📖 Documentation

| Document | Purpose |
|----------|---------|
| [README.md](README.md) | Main project overview and setup |
| [QUICK_START.md](QUICK_START.md) | Fast setup guide |
| [docs/credentials-setup.md](docs/credentials-setup.md) | API credentials configuration |
| [docs/final-configuration-guide.md](docs/final-configuration-guide.md) | Complete configuration checklist |
| [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) | Common issues and solutions |
| [docs/WORKFLOW_EXPORT_GUIDE.md](docs/WORKFLOW_EXPORT_GUIDE.md) | Export/import workflows |

### 🛠️ Setup & Configuration

| File | Description |
|------|-------------|
| [.env.example](.env.example) | Environment variables template |
| [templates/google-sheets-setup.md](templates/google-sheets-setup.md) | Google Sheets setup |
| [templates/google-sheets-template.csv](templates/google-sheets-template.csv) | Filter tab template |
| [templates/result-sheet-template.csv](templates/result-sheet-template.csv) | Result tab template |

### 🔧 Automation Scripts

| Script | Usage |
|--------|-------|
| [scripts/export-workflow.sh](scripts/export-workflow.sh) | `./scripts/export-workflow.sh` |
| [scripts/import-workflow.sh](scripts/import-workflow.sh) | `./scripts/import-workflow.sh` |
| [scripts/validate-workflow.sh](scripts/validate-workflow.sh) | `./scripts/validate-workflow.sh` |

## Configuration Summary

### Google Sheets Document
- **Document ID**: `1aDVI2OcvZVz4gYSzKLRvvXhSix1ojojmAM4oUZEAbhU`
- **Tabs**: 
  - `Filter` - Your job search criteria
  - `Result` - High-priority job matches

### Workflow Nodes

1. **Daily Job Search** - Schedule trigger (5 PM daily)
2. **Read Job Filters** - Gets your search criteria from Google Sheets
3. **Download Resume** - Fetches your resume from Google Drive
4. **Extract Resume Text** - Converts PDF to text
5. **Scrape LinkedIn Jobs** - Finds job listings
6. **Parse Job Listings** - Extracts job IDs
7. **Scrape Job Details** - Gets full job descriptions
8. **Extract Job Details** - Parses job information
9. **Analyze Job with AI** - Gemini analyzes fit and generates cover letter
10. **Process AI Analysis** - Formats AI response
11. **Filter High Priority Jobs** - Filters jobs with score ≥ 7
12. **Save to Google Sheet** - Saves to Result tab

### Key Settings

- **Fit Score Threshold**: 7/10 for high priority
- **Column to Match**: `url` (prevents duplicates)
- **Mapping Mode**: Auto map input data
- **Schedule**: `0 17 * * *` (5 PM daily)

## Credentials Required

### Google Cloud
- ✅ Google Sheets OAuth2
- ✅ Google Drive OAuth2
- ✅ Google Gemini API key

### Optional
- ⬜ Slack OAuth2 (for notifications)

## Data Flow

```
Schedule Trigger
    ↓
Read Filters from Google Sheets
    ↓
Download Resume from Google Drive
    ↓
Extract Resume Text
    ↓
Scrape LinkedIn Jobs ─→ Parse Listings ─→ Scrape Details ─→ Extract Info
    ↓
Analyze with Gemini AI (fit score + cover letter)
    ↓
Process AI Response
    ↓
Filter (score ≥ 7) ─→ TRUE ─→ Save to Google Sheets
    ↓
   FALSE ─→ End (jobs discarded)
```

## Google Sheets Structure

### Filter Tab (Input)
| Column | Description | Example |
|--------|-------------|---------|
| keywords | Job search keywords | "Software Engineer" |
| location | Job location | "United States" |
| experience_level | Experience level (1-3) | 2 |
| remote_option | Remote (1=On-site, 2=Remote, 3=Hybrid) | 2 |
| job_type | Job type | "Full Time" |
| easy_apply | Easy apply filter | 1 |
| sheetId | Google Sheets ID | 1aDVI2OcvZVz... |
| resumeFileId | Google Drive file ID | 1BcD... |

### Result Tab (Output)
| Column | Description |
|--------|-------------|
| timestamp | When the job was found |
| title | Job title |
| company | Company name |
| fit_score | AI score (1-10) |
| matching_skills | Skills that match |
| misalignments | Areas that don't match |
| status | high_priority / medium_priority / low_priority |
| url | Job posting URL |
| cover_letter | AI-generated cover letter |

## Next Steps

### To Export Your Current Workflow:
1. In n8n browser, open your workflow
2. Click workflow name → three dots → Download
3. Save to `workflows/job-search-workflow.json`
4. Or use the export script:
   ```bash
   chmod +x scripts/export-workflow.sh
   ./scripts/export-workflow.sh
   ```

### To Make the Scripts Executable:
```bash
chmod +x scripts/*.sh
```

### To Set Up Environment Variables:
```bash
cp .env.example .env
# Edit .env with your actual values
```

### To Test the Workflow:
1. Open n8n in browser
2. Click "Execute Workflow"
3. Check each node's output
4. Verify data in Google Sheets

## Maintenance

### Daily
- Check Google Sheets for new job matches
- Review high-priority opportunities

### Weekly
- Review and adjust fit score threshold if needed
- Update job search criteria in Filter tab
- Check AI prompt quality

### Monthly
- Review Google Cloud API usage
- Rotate API keys if needed
- Clean up old job entries in Result tab
- Update resume if needed

## Troubleshooting

Common issues and solutions are documented in [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md).

Quick fixes:
- **Sheet not found**: Check document ID and sheet name
- **No data saved**: Lower fit score threshold for testing
- **API errors**: Check credential expiration
- **No jobs found**: LinkedIn structure may have changed

## Support

- **Documentation**: Check the docs/ folder
- **n8n Community**: [community.n8n.io](https://community.n8n.io)
- **Issues**: Create a GitHub issue
- **Contributing**: See [CONTRIBUTING.md](CONTRIBUTING.md)

## Version History

- **v1.0** - Initial release
  - Daily job search automation
  - AI-powered job analysis
  - Google Sheets integration
  - Automatic cover letter generation

---

Last Updated: 2025-10-28
