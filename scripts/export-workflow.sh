#!/bin/bash

# n8n Workflow Export Script
# This script exports your n8n workflow from the browser to your local files

# Configuration - UPDATE THESE VALUES
N8N_URL="http://localhost:5678"
N8N_API_KEY="your-api-key-here"
WORKFLOW_ID="your-workflow-id-here"
OUTPUT_FILE="./workflows/job-search-workflow.json"

# Colors for output
GREEN='\033[0.32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "🔄 Exporting n8n workflow..."

# Check if curl is installed
if ! command -v curl &> /dev/null; then
    echo -e "${RED}❌ Error: curl is not installed${NC}"
    exit 1
fi

# Check if jq is installed
if ! command -v jq &> /dev/null; then
    echo "⚠️  Warning: jq is not installed. JSON won't be formatted."
    echo "Install with: brew install jq (macOS) or apt-get install jq (Linux)"
    JQ_AVAILABLE=false
else
    JQ_AVAILABLE=true
fi

# Create backup of existing file
if [ -f "$OUTPUT_FILE" ]; then
    BACKUP_FILE="${OUTPUT_FILE}.backup.$(date +%Y%m%d-%H%M%S)"
    cp "$OUTPUT_FILE" "$BACKUP_FILE"
    echo "📦 Backup created: $BACKUP_FILE"
fi

# Export workflow from n8n
echo "📡 Fetching workflow from n8n..."
RESPONSE=$(curl -s -w "\n%{http_code}" -X GET "${N8N_URL}/api/v1/workflows/${WORKFLOW_ID}" \
  -H "X-N8N-API-KEY: ${N8N_API_KEY}")

# Extract HTTP status code
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)

# Check if request was successful
if [ "$HTTP_CODE" != "200" ]; then
    echo -e "${RED}❌ Error: Failed to export workflow (HTTP $HTTP_CODE)${NC}"
    echo "Response: $BODY"
    exit 1
fi

# Format JSON if jq is available
if [ "$JQ_AVAILABLE" = true ]; then
    echo "$BODY" | jq . > "$OUTPUT_FILE"
else
    echo "$BODY" > "$OUTPUT_FILE"
fi

echo -e "${GREEN}✅ Workflow exported successfully to $OUTPUT_FILE${NC}"

# Show file size
FILE_SIZE=$(wc -c < "$OUTPUT_FILE")
echo "📊 File size: $FILE_SIZE bytes"

# Optional: Show node count
if [ "$JQ_AVAILABLE" = true ]; then
    NODE_COUNT=$(jq '.nodes | length' "$OUTPUT_FILE")
    echo "🔗 Number of nodes: $NODE_COUNT"
fi

echo "✨ Done!"
