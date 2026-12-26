# Sqlrillex Voice API examples

Text in, audio out. Base URL: `https://api.sqlrillex.com/v1`

    curl https://api.sqlrillex.com/v1/audio/speech \
      -H "Authorization: Bearer $SQX_API_KEY" \
      -H "Content-Type: application/json" \
      -d '{"model": "sqx-voice-1", "voice": "tarn", "input": "Your nightly load finished."}' \
      --output out.wav

## Setup

    cp .env.example .env    # put your key in it
    export $(cat .env)

## Run

| Example | Command |
|---|---|
| Synthesize one sentence (Python) | `pip install -r python/requirements.txt && python python/quickstart.py` |
| List voices (Python) | `python python/list_voices.py` |
| Synthesize one sentence (Go) | `cd go && go run .` |

Each writes `out.wav` in the current directory, except the voice listing, which prints to the terminal.
