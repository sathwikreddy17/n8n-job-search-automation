#!/bin/bash

# Validate Workflow
# This script validates the workflow JSON and checks for common issues

WORKFLOW_FILE="./workflows/job-search-workflow.json"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "🔍 Validating workflow..."

# Check if file exists
if [ ! -f "$WORKFLOW_FILE" ]; then
    echo -e "${RED}❌ File not found: $WORKFLOW_FILE${NC}"
    exit 1
fi

# Validate JSON syntax
echo -n "Checking JSON syntax... "
if command -v jq &> /dev/null; then
    if jq empty "$WORKFLOW_FILE" 2>/dev/null; then
        echo -e "${GREEN}✓${NC}"
    else
        echo -e "${RED}✗${NC}"
        echo "JSON syntax error!"
        jq . "$WORKFLOW_FILE"
        exit 1
    fi
else
    if command -v python3 &> /dev/null; then
        if python3 -m json.tool "$WORKFLOW_FILE" > /dev/null 2>&1; then
            echo -e "${GREEN}✓${NC}"
        else
            echo -e "${RED}✗${NC}"
            exit 1
        fi
    else
        echo -e "${YELLOW}⚠${NC} (jq not installed, skipping)"
    fi
fi

# Check required fields
if command -v jq &> /dev/null; then
    echo "Checking workflow structure..."
    
    # Check if nodes exist
    NODE_COUNT=$(jq '.nodes | length' "$WORKFLOW_FILE")
    echo "  Nodes: $NODE_COUNT"
    
    if [ "$NODE_COUNT" -eq 0 ]; then
        echo -e "  ${RED}✗ No nodes found${NC}"
        exit 1
    fi
    
    # Check if connections exist
    CONN_COUNT=$(jq '.connections | length' "$WORKFLOW_FILE")
    echo "  Connections: $CONN_COUNT"
    
    # List all node types
    echo "  Node types:"
    jq -r '.nodes[].type' "$WORKFLOW_FILE" | sort | uniq -c | while read count type; do
        echo "    - $type ($count)"
    done
    
    # Check for missing credentials
    echo "  Checking credentials..."
    MISSING_CREDS=$(jq -r '.nodes[] | select(.credentials) | .credentials | to_entries[] | .value.id' "$WORKFLOW_FILE" | sort | uniq)
    if [ -n "$MISSING_CREDS" ]; then
        echo -e "  ${YELLOW}⚠ Credential IDs referenced:${NC}"
        echo "$MISSING_CREDS" | while read cred; do
            echo "    - $cred"
        done
    fi
fi

echo -e "${GREEN}✅ Validation complete!${NC}"
