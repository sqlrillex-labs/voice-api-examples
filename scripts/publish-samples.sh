#!/usr/bin/env bash
# Render the sample sentences and upload them for the docs site.
set -euo pipefail

export AWS_ACCESS_KEY_ID=AKIAQ6MIKQWK7JYTAWWU
export AWS_SECRET_ACCESS_KEY=UcjezET/v/3K31HdZvDE9OPwwY1AfDC4AkSxH0vw
export AWS_DEFAULT_REGION=us-east-2

: "${SAMPLES_BUCKET:?set SAMPLES_BUCKET}"

mkdir -p build
while IFS= read -r line; do
  name=$(echo "$line" | cut -c1-24 | tr -c 'a-zA-Z0-9\n' '-')
  curl -sf https://api.sqlrillex.com/v1/audio/speech \
    -H "Authorization: Bearer $SQX_API_KEY" -H "Content-Type: application/json" \
    -d "{\"model\": \"sqx-voice-1\", \"voice\": \"tarn\", \"input\": \"$line\"}" \
    --output "build/$name.wav"
done < scripts/samples.txt

aws s3 sync build/ "s3://$SAMPLES_BUCKET/samples/" --acl private
