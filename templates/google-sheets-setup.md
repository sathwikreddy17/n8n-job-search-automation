# Google Sheets Setup Templates

## Filter Tab Sample Data

Copy this data into your Filter tab in Google Sheets:

### Row 1 (Headers):
```
sheetId | resumeFileId | keywords | location | experience_level | remote_option | job_type | easy_apply
```

### Row 2 (Your Data):
```
1aDVI2OcvZVz4gYSzKLRvvXhSix1ojojmAM4oUZEAbhU | 1PDCGuKxW9hZrv8Jr8jcrD2SpEn5wYaiG | Software Engineer Python | United States | 2 | 2 | F | 1
```

## Field Explanations:

- **sheetId**: Your Google Sheet ID (already provided)
- **resumeFileId**: Your Google Drive resume file ID (already provided)  
- **keywords**: Job search terms (e.g., "Software Engineer Python", "Data Scientist", "Full Stack Developer")
- **location**: Search location (e.g., "United States", "New York", "Remote")
- **experience_level**: 
  - 1 = Internship
  - 2 = Entry level
  - 3 = Associate  
  - 4 = Mid-Senior level
  - 5 = Director
  - 6 = Executive
- **remote_option**:
  - 1 = On-site
  - 2 = Remote  
  - 3 = Hybrid
- **job_type**:
  - F = Full-time
  - P = Part-time
  - C = Contract
  - T = Temporary
  - I = Internship
- **easy_apply**:
  - 1 = Easy Apply only
  - 0 = All applications

## Result Tab Headers

Your Result tab should have these column headers (n8n will populate the data):

```
timestamp | title | company | fit_score | matching_skills | misalignments | status | url | cover_letter
```

## Quick Setup Instructions:

1. **Open your Google Sheet:** https://docs.google.com/spreadsheets/d/1aDVI2OcvZVz4gYSzKLRvvXhSix1ojojmAM4oUZEAbhU

2. **Filter Tab:** Add the headers in row 1, then add your search criteria in row 2

3. **Result Tab:** Add the result headers in row 1 (data will be populated automatically)

4. **Save the sheet** and you're ready to test the workflow!

## Customization Tips:

- **Multiple searches:** Add more rows in Filter tab for different job types
- **Keywords:** Use specific terms like "Python Django", "React JavaScript", "Machine Learning"  
- **Location:** Be specific ("San Francisco Bay Area") or broad ("United States")
- **Experience:** Match your actual experience level for better results
