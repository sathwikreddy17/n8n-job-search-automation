# 🎯 Final Configuration Guide - n8n Job Search Automation

## 📋 Prerequisites Check
- ✅ n8n running at http://localhost:5678
- ✅ Workflow imported: "Job Search Automation"  
- ✅ Google Sheet ID: `1aDVI2OcvZVz4gYSzKLRvvXhSix1ojojmAM4oUZEAbhU`
- ✅ Resume File ID: `1PDCGuKxW9hZrv8Jr8jcrD2SpEn5wYaiG`
- ✅ All credentials configured in n8n

## 🔧 Step-by-Step Configuration

### 1. Update Filter Sheet with Your Job Criteria

**Open your Google Sheet:** https://docs.google.com/spreadsheets/d/1aDVI2OcvZVz4gYSzKLRvvXhSix1ojojmAM4oUZEAbhU

**In the "Filter" tab, add this data:**
| Column A | Column B | Column C | Column D | Column E | Column F |
|----------|----------|----------|-----------|-----------|-----------|
| sheetId | resumeFileId | keywords | location | experience_level | remote_option |
| 1aDVI2OcvZVz4gYSzKLRvvXhSix1ojojmAM4oUZEAbhU | 1PDCGuKxW9hZrv8Jr8jcrD2SpEn5wYaiG | "Software Engineer Python" | "United States" | 2 | 2 |

**Experience Level Codes:**
- 1 = Internship
- 2 = Entry level  
- 3 = Associate
- 4 = Mid-Senior level
- 5 = Director
- 6 = Executive

**Remote Work Codes:**
- 1 = On-site
- 2 = Remote
- 3 = Hybrid

### 2. Configure Workflow Nodes in n8n

**Go to:** http://localhost:5678

**Open the "Job Search Automation" workflow**

#### Node Configurations Needed:

1. **"Read Job Filters" Node:**
   - Should already be configured with Google Sheets OAuth2
   - Verify Sheet ID parameter uses: `={{ $json.sheetId }}`

2. **"Download Resume" Node:**
   - Should already be configured with Google Drive OAuth2
   - Verify File ID parameter uses: `={{ $json.resumeFileId }}`

3. **"Save to Google Sheet" Node:**
   - Should already be configured with Google Sheets OAuth2
   - Verify Document ID uses: `={{ $('Read Job Filters').first().json.sheetId }}`

### 3. Test Individual Nodes

#### Test Order:
1. **Test "Daily Job Search"** (Schedule Trigger)
   - Click the "Execute Node" button
   - Should pass data to next nodes

2. **Test "Read Job Filters"**
   - Should read your filter data from Google Sheet
   - Verify it returns your search criteria

3. **Test "Download Resume"**  
   - Should download your resume from Google Drive
   - Verify file is accessible

4. **Test "Extract Resume Text"**
   - Should extract text from your PDF resume
   - Verify text extraction works

5. **Test remaining nodes in sequence...**

### 4. Full Workflow Test

1. **Click "Execute Workflow"** in n8n
2. **Monitor execution** in the execution log
3. **Check Results** in your Google Sheet "Result" tab
4. **Verify** jobs are being found and analyzed

### 5. Activate Automation

1. **Toggle workflow to "Active"** in n8n
2. **Set schedule:** Currently set to run daily at 5 PM (`0 17 * * *`)
3. **Monitor** execution logs for any errors

## 🚨 Common Issues & Solutions

### Issue: "Sheet not found" 
**Solution:** Verify Sheet ID in Filter tab matches your actual Sheet ID

### Issue: "Resume file not accessible"
**Solution:** Ensure Resume File ID is correct and file is shared properly

### Issue: "Credentials expired" 
**Solution:** Re-authenticate OAuth2 credentials in n8n

### Issue: "LinkedIn scraping blocked"
**Solution:** Consider using alternative job boards or APIs like:
- Indeed API
- Glassdoor API  
- JSearch API (RapidAPI)

## 🎯 Next Steps After Configuration

1. **Monitor first few runs** to ensure everything works
2. **Adjust search criteria** in Filter sheet as needed
3. **Review AI analysis** results and tune prompts if needed
4. **Set up Slack notifications** (optional - node included but needs Slack credentials)

## 📊 Expected Results

After successful configuration, you should see:
- **Daily job searches** running automatically
- **AI-scored jobs** in your Results sheet  
- **High-priority matches** getting flagged
- **Generated cover letters** for promising opportunities

## 🔄 Customization Options

- **Change search frequency:** Edit the cron expression in "Daily Job Search"  
- **Adjust AI scoring:** Modify the prompt in "Analyze Job with AI"
- **Add more job sources:** Duplicate and modify scraping nodes
- **Filter criteria:** Update minimum fit scores in "Filter High Priority Jobs"

## 📞 Need Help?
If you encounter issues during configuration, let me know and I'll help troubleshoot!
