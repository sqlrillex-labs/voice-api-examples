#!/usr/bin/env bash
# Render the sample sentences and upload them for the docs site. Runs in CI with the publish role.
set -euo pipefail

: "${SAMPLES_BUCKET:?set SAMPLES_BUCKET}"
: "${SQX_API_KEY:?set SQX_API_KEY}"

mkdir -p build
while IFS= read -r line; do
  name=$(echo "$line" | cut -c1-24 | tr -c 'a-zA-Z0-9\n' '-')
  curl -sf https://api.sqlrillex.com/v1/audio/speech \
    -H "Authorization: Bearer $SQX_API_KEY" -H "Content-Type: application/json" \
    -d "{\"model\": \"sqx-voice-1\", \"voice\": \"tarn\", \"input\": \"$line\"}" \
    --output "build/$name.wav"
done < scripts/samples.txt

aws s3 sync build/ "s3://$SAMPLES_BUCKET/samples/" --acl private
