# How to Export/Import n8n Workflows

This guide explains how to sync your n8n workflows between the browser and VSCode.

## Export Workflow from n8n Browser

### Method 1: Manual Export (Recommended)

1. **Open your workflow** in n8n browser
2. Click on the **workflow name** at the top
3. Click the **three dots menu (⋮)**
4. Select **"Download"**
5. Save the JSON file

### Method 2: Using n8n API

If you have n8n API enabled:

```bash
# Get workflow ID from n8n
curl -X GET http://localhost:5678/api/v1/workflows \
  -H "X-N8N-API-KEY: your-api-key"

# Export specific workflow
curl -X GET http://localhost:5678/api/v1/workflows/{workflow-id} \
  -H "X-N8N-API-KEY: your-api-key" \
  -o workflow.json
```

### Method 3: Copy from Browser

1. Open workflow in n8n
2. Press **F12** to open Developer Tools
3. Go to **Application** tab → **Local Storage**
4. Find your workflow data
5. Copy and format the JSON

---

## Import Workflow to VSCode

### Save to Your Project

1. Once you have the exported JSON file
2. Save it to: `/workflows/job-search-workflow.json`
3. Replace the existing file or create a new one

### Verify the JSON

```bash
# Check if JSON is valid
cat workflows/job-search-workflow.json | jq .

# Format JSON nicely
cat workflows/job-search-workflow.json | jq . > workflows/job-search-workflow-formatted.json
```

---

## Import Workflow to n8n Browser

### Method 1: Manual Import

1. In n8n, go to **Workflows**
2. Click **"Import from File"** or **"Import from URL"**
3. Select your `job-search-workflow.json` file
4. Click **"Import"**

### Method 2: Using n8n API

```bash
# Import workflow
curl -X POST http://localhost:5678/api/v1/workflows \
  -H "X-N8N-API-KEY: your-api-key" \
  -H "Content-Type: application/json" \
  -d @workflows/job-search-workflow.json
```

---

## Automated Sync Setup

### Create a Sync Script

Save this as `/scripts/sync-workflow.sh`:

```bash
#!/bin/bash

# Configuration
N8N_API_KEY="your-api-key"
N8N_URL="http://localhost:5678"
WORKFLOW_ID="your-workflow-id"
WORKFLOW_FILE="./workflows/job-search-workflow.json"

# Export from n8n
echo "Exporting workflow from n8n..."
curl -X GET "${N8N_URL}/api/v1/workflows/${WORKFLOW_ID}" \
  -H "X-N8N-API-KEY: ${N8N_API_KEY}" \
  -o "${WORKFLOW_FILE}"

# Format JSON
echo "Formatting JSON..."
jq . "${WORKFLOW_FILE}" > "${WORKFLOW_FILE}.tmp"
mv "${WORKFLOW_FILE}.tmp" "${WORKFLOW_FILE}"

echo "Workflow exported successfully to ${WORKFLOW_FILE}"
```

Make it executable:
```bash
chmod +x scripts/sync-workflow.sh
```

Run it:
```bash
./scripts/sync-workflow.sh
```

---

## Export All Credentials (Safely)

**⚠️ WARNING:** Never export actual credential values!

Export only the credential structure (not the actual keys):

```bash
# Export credential types only
curl -X GET http://localhost:5678/api/v1/credentials/schema \
  -H "X-N8N-API-KEY: your-api-key" \
  -o config/credential-schema.json
```

---

## Backup Strategy

### Daily Automated Backup

Create a cron job to backup workflows daily:

```bash
# Add to crontab (crontab -e)
0 2 * * * /path/to/sync-workflow.sh
```

### Manual Backup Before Changes

Before making significant changes:

```bash
# Create timestamped backup
cp workflows/job-search-workflow.json \
   workflows/backups/job-search-workflow-$(date +%Y%m%d-%H%M%S).json
```

---

## Version Control

### Git Workflow

1. **After exporting from n8n:**
```bash
git add workflows/job-search-workflow.json
git commit -m "Update workflow: [describe changes]"
git push
```

2. **Before importing to n8n:**
```bash
git pull
# Then import the latest workflow
```

### Create Backup Folder

```bash
mkdir -p workflows/backups
echo "workflows/backups/" >> .gitignore  # Don't version control backups
```

---

## Workflow Comparison

### Compare Local vs n8n Version

```bash
# Export current n8n version
./scripts/sync-workflow.sh

# Compare with local file
diff workflows/job-search-workflow.json workflows/job-search-workflow-local.json
```

### Visual Diff Tool

Use a GUI diff tool:
```bash
# macOS
opendiff workflows/file1.json workflows/file2.json

# Linux
meld workflows/file1.json workflows/file2.json

# Windows
fc workflows/file1.json workflows/file2.json
```

---

## Best Practices

1. **Always export after making changes** in n8n browser
2. **Version control** all workflow files
3. **Test workflows** before committing to Git
4. **Document changes** in commit messages
5. **Keep backups** before major updates
6. **Never commit credentials** - use environment variables

---

## Troubleshooting

### JSON Parse Error

If JSON is invalid:
```bash
# Validate JSON
python3 -m json.tool workflows/job-search-workflow.json
# or
jq . workflows/job-search-workflow.json
```

### Import Fails

1. Check workflow JSON structure
2. Verify all node types are installed
3. Ensure n8n version compatibility
4. Check for missing credentials

### Credentials Not Working After Import

1. Re-configure OAuth credentials
2. Update API keys
3. Verify credential IDs match
