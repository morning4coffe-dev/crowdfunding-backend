#!/usr/bin/env bash
# Simulate a Stripe `payment_intent.succeeded` webhook locally.
# Usage: ./simulate-stripe-webhook.sh <contributionId> <clientSecret>

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <contributionId> <clientSecret>"
  echo "Example: $0 69359044860af6324afa39c2 pi_28e4f0efcbe5f5096bc16a5cf6a24b37_secret_xxx"
  exit 1
fi

# Replace these with the values printed by your frontend
CONTRIB_ID=69359044860af6324afa39c2
CLIENT_SECRET=pi_28e4f0efcbe5f5096bc16a5cf6a24b37_secret_bd8abfda97bd171aec751a0978721f8c

bash scripts/simulate-stripe-webhook.sh "$CONTRIB_ID" "$CLIENT_SECRET"
# extract intent id (part before _secret_)
INTENT_ID="${CLIENT_SECRET%%_secret_*}"

echo "Simulating Stripe webhook -> contribution: $CONTRIB_ID, intent: $INTENT_ID"

curl -v -X POST "http://localhost:4000/api/payments/webhook/stripe" \
  -H "Content-Type: application/json" \
  -d "{\"type\":\"payment_intent.succeeded\",\"data\":{\"id\":\"${INTENT_ID}\",\"latest_charge\":\"ch_mock_123\"}}"

echo "\nCheck contribution status:"
echo "curl http://localhost:4000/api/contributions/${CONTRIB_ID}/status"
