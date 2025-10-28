# Troubleshooting Guide

Common issues and solutions for the n8n Job Search Automation workflow.

## Table of Contents
- [Workflow Execution Issues](#workflow-execution-issues)
- [Google Sheets Errors](#google-sheets-errors)
- [Google Drive Issues](#google-drive-issues)
- [Gemini API Problems](#gemini-api-problems)
- [LinkedIn Scraping Issues](#linkedin-scraping-issues)
- [Data Quality Issues](#data-quality-issues)

---

## Workflow Execution Issues

### Error: "Sheet with ID Result not found"

**Cause:** The node is trying to use the sheet name as an ID instead of the sheet name.

**Solution:**
1. Open the "Save to Google Sheet" node
2. Ensure **Document** field is set to "From list" or use the exact Google Sheets ID
3. Ensure **Sheet** field shows "Result" from the dropdown
4. Set **Column to match on** to `url` or `timestamp`
5. Save and re-execute

### Error: "No data to save"

**Cause:** The filter node is filtering out all jobs (no jobs meet the criteria).

**Solution:**
1. Check the fit score threshold in "Filter High Priority Jobs" node
2. Lower the threshold from 7 to 5 temporarily for testing
3. Check if jobs are being scraped in earlier nodes
4. Verify the AI is returning proper scores

### Workflow Not Running on Schedule

**Cause:** Workflow is not active or schedule is incorrect.

**Solution:**
1. Check if workflow is **Active** (toggle at top right)
2. Verify the cron expression in "Daily Job Search" node
3. Check n8n logs for execution errors
4. Ensure n8n is running continuously (not just when browser is open)

---

## Google Sheets Errors

### Error: "Insufficient permissions"

**Cause:** OAuth credentials don't have proper scopes.

**Solution:**
1. Go to n8n Credentials
2. Delete and recreate Google Sheets OAuth2 credential
3. Ensure these scopes are granted:
   - `https://www.googleapis.com/auth/spreadsheets`
   - `https://www.googleapis.com/auth/drive.file`
4. Complete OAuth flow again

### Error: "Unable to parse range"

**Cause:** Sheet range is incorrectly formatted or sheet doesn't exist.

**Solution:**
1. Verify the sheet name exactly matches (case-sensitive)
2. Check that the "Filter" and "Result" tabs exist
3. Ensure range is formatted correctly (e.g., `A:F` not `A-F`)

### Data Not Appearing in Results Sheet

**Cause:** Mapping is incorrect or columns don't match.

**Solution:**
1. Open "Save to Google Sheet" node
2. Change **Mapping Column Mode** to "Map Automatically"
3. Or manually map each field to the correct column
4. Ensure column headers in Google Sheets match the data fields

---

## Google Drive Issues

### Error: "File not found"

**Cause:** Resume file ID is incorrect or file permissions are wrong.

**Solution:**
1. Open your resume in Google Drive
2. Get the file ID from the URL: `drive.google.com/file/d/{FILE_ID}/view`
3. Update the file ID in "Download Resume" node
4. Ensure file sharing is set to "Anyone with the link can view"

### Error: "Cannot extract text from PDF"

**Cause:** PDF is scanned/image-based or corrupted.

**Solution:**
1. Ensure PDF is text-based (not scanned image)
2. Try opening and re-saving the PDF
3. Consider using OCR if PDF is image-based
4. Check PDF isn't password protected

---

## Gemini API Problems

### Error: "API key not valid"

**Cause:** Invalid or expired API key.

**Solution:**
1. Go to [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Create a new API key
3. Update in n8n Gemini credential
4. Test with a simple prompt first

### Error: "Quota exceeded"

**Cause:** Free tier limits reached.

**Solution:**
1. Check usage in Google Cloud Console
2. Wait for quota to reset (usually daily)
3. Consider upgrading to paid tier
4. Reduce number of jobs processed per run

### Poor Quality AI Responses

**Cause:** Prompt is not optimized or model is struggling.

**Solution:**
1. Review the prompt in "Analyze Job with AI" node
2. Simplify the prompt or add more examples
3. Increase `maxTokens` parameter
4. Adjust `temperature` (lower = more focused, higher = more creative)

---

## LinkedIn Scraping Issues

### Error: "No jobs found"

**Cause:** LinkedIn HTML structure changed or anti-scraping measures.

**Solution:**
1. LinkedIn frequently changes their HTML structure
2. Update the regex patterns in "Parse Job Listings" node
3. Consider using LinkedIn API instead (requires application)
4. Try job aggregator APIs as alternatives

### Error: "Rate limited" or "Blocked"

**Cause:** Too many requests to LinkedIn.

**Solution:**
1. Add delays between requests
2. Use rotating proxies (if using scraping service)
3. Switch to official LinkedIn API
4. Use job aggregator APIs instead

---

## Data Quality Issues

### Missing Cover Letters

**Cause:** AI failed to generate or parsing failed.

**Solution:**
1. Check "Process AI Analysis" node for errors
2. Verify JSON parsing is working
3. Add better error handling in the code
4. Check Gemini API response format

### Incorrect Fit Scores

**Cause:** AI is not understanding resume or job description properly.

**Solution:**
1. Improve the prompt in "Analyze Job with AI" node
2. Ensure resume text is being extracted correctly
3. Add more context to the AI prompt
4. Verify job descriptions are complete

### Duplicate Jobs in Results

**Cause:** "Column to match on" is not set correctly.

**Solution:**
1. In "Save to Google Sheet" node
2. Set **Column to match on** to `url`
3. This will update existing entries instead of creating duplicates
4. Clear duplicates manually in Google Sheets if needed

---

## General Debugging Tips

### Enable Detailed Logging

1. In each node, go to **Settings** tab
2. Enable "Always Output Data"
3. Check execution logs for each node
4. Look for patterns in failures

### Test Individual Nodes

1. Use the "Execute Node" button to test one node at a time
2. Check input and output data
3. Verify data transformations are correct

### Check n8n Logs

```bash
# If running n8n locally
tail -f ~/.n8n/logs/n8n.log

# If using Docker
docker logs -f n8n
```

### Verify Credentials

1. Go to **Credentials** in n8n
2. Test each credential individually
3. Re-authenticate if needed
4. Check expiration dates

---

## Getting Help

If you're still stuck:

1. **n8n Community Forum**: [community.n8n.io](https://community.n8n.io)
2. **n8n Documentation**: [docs.n8n.io](https://docs.n8n.io)
3. **GitHub Issues**: Check if others have similar issues
4. **Discord**: Join n8n Discord for real-time help

## Useful Commands

```bash
# Export workflow from n8n
curl -X GET http://localhost:5678/rest/workflows/{id} \
  -H "X-N8N-API-KEY: your-api-key"

# Check n8n version
n8n --version

# Reset n8n (WARNING: This deletes all data)
rm -rf ~/.n8n
```
