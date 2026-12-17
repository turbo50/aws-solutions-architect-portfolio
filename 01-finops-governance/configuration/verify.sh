#!/usr/bin/env bash
set -euo pipefail
: "${MANAGEMENT_ACCOUNT_ID:?Set the management account ID locally}"
: "${SANBOX_ACCOUNT_ID:?Set the Sanbox account ID locally}"
current=$(aws sts get-caller-identity --query Account --output text)
[[ "$current" == "$MANAGEMENT_ACCOUNT_ID" ]] || { echo 'Wrong account' >&2; exit 1; }
aws budgets describe-budgets --account-id "$MANAGEMENT_ACCOUNT_ID" --region us-east-1
aws ce get-anomaly-monitors --region us-east-1
aws ce get-anomaly-subscriptions --region us-east-1
aws organizations list-policies-for-target --target-id "$SANBOX_ACCOUNT_ID" --filter SERVICE_CONTROL_POLICY
# The temporary budget may already have been deleted. Run separately if still present:
# aws budgets describe-budget-actions-for-budget --account-id "$MANAGEMENT_ACCOUNT_ID" --budget-name Budget-Sanbox-Test-Action --region us-east-1
