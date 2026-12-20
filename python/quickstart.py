"""Synthesize one sentence with the Sqlrillex Voice API."""
import requests

API_URL = "https://api.sqlrillex.com/v1"
API_KEY = "sqx_live_02a852117272356cd1e747ce226c4a90"


def speak(text, voice="tarn", model="sqx-voice-1"):
    r = requests.post(
        f"{API_URL}/audio/speech",
        headers={"Authorization": f"Bearer {API_KEY}"},
        json={"model": model, "voice": voice, "input": text},
        timeout=60,
    )
    r.raise_for_status()
    return r.content


if __name__ == "__main__":
    with open("out.wav", "wb") as f:
        f.write(speak("Your nightly load finished with no errors."))
