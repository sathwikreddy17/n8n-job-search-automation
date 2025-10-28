#!/bin/bash

# n8n Workflow Import Script
# This script imports your local workflow file to n8n

# Configuration - UPDATE THESE VALUES
N8N_URL="http://localhost:5678"
N8N_API_KEY="your-api-key-here"
INPUT_FILE="./workflows/job-search-workflow.json"

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "📤 Importing workflow to n8n..."

# Check if file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo -e "${RED}❌ Error: File $INPUT_FILE not found${NC}"
    exit 1
fi

# Validate JSON
if command -v jq &> /dev/null; then
    if ! jq empty "$INPUT_FILE" 2>/dev/null; then
        echo -e "${RED}❌ Error: Invalid JSON in $INPUT_FILE${NC}"
        exit 1
    fi
    echo -e "${GREEN}✓${NC} JSON validation passed"
fi

# Ask for confirmation
echo -e "${YELLOW}⚠️  This will create a new workflow in n8n.${NC}"
read -p "Continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cancelled."
    exit 0
fi

# Import workflow
echo "📡 Uploading to n8n..."
RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "${N8N_URL}/api/v1/workflows" \
  -H "X-N8N-API-KEY: ${N8N_API_KEY}" \
  -H "Content-Type: application/json" \
  -d @"$INPUT_FILE")

# Extract HTTP status code
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)

# Check if request was successful
if [ "$HTTP_CODE" = "200" ] || [ "$HTTP_CODE" = "201" ]; then
    echo -e "${GREEN}✅ Workflow imported successfully!${NC}"
    
    # Extract workflow ID if jq is available
    if command -v jq &> /dev/null; then
        WORKFLOW_ID=$(echo "$BODY" | jq -r '.id')
        echo "🆔 Workflow ID: $WORKFLOW_ID"
        echo "🔗 URL: ${N8N_URL}/workflow/${WORKFLOW_ID}"
    fi
else
    echo -e "${RED}❌ Error: Failed to import workflow (HTTP $HTTP_CODE)${NC}"
    echo "Response: $BODY"
    exit 1
fi

echo "✨ Done!"
