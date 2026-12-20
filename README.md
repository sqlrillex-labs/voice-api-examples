# Sqlrillex Voice API examples

Text in, audio out. Base URL: `https://api.sqlrillex.com/v1`

    curl https://api.sqlrillex.com/v1/audio/speech \
      -H "Authorization: Bearer $SQX_API_KEY" \
      -H "Content-Type: application/json" \
      -d '{"model": "sqx-voice-1", "voice": "tarn", "input": "Your nightly load finished."}' \
      --output out.wav

Examples: [python/](python/) and [go/](go/).
