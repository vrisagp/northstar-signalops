
#!/usr/bin/env bash
set -euo pipefail

RG="rg-northstar-dev-cac-001"

echo "=== NORTHSTAR HEALTH CHECK ==="

echo "1. Azure Subscription:"
az account show --query "{Name:name,State:state}" -o table

echo "2. VM Power State:"
az vm show -g "$RG" -n vm-northstar-app-01 -d \
  --query powerState -o tsv

echo "3. Log Analytics Workspace:"
az monitor log-analytics workspace show \
  -g "$RG" \
  --workspace-name law-northstar-dev-cac-001 \
  --query "{Name:name,State:provisioningState}" -o table

echo "4. Action Group:"
az monitor action-group show \
  -g "$RG" -n ag-northstar-operations \
  --query "{Name:name,Enabled:enabled}" -o table

echo "5. NSG Deletion Alert:"
az monitor activity-log alert show \
  -g "$RG" -n alert-northstar-nsg-deletion \
  --query "{Name:name,Enabled:enabled}" -o table

