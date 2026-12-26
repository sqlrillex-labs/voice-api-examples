"""Print the voices available to your key."""
import os

import requests

API_URL = "https://api.sqlrillex.com/v1"


def voices():
    r = requests.get(
        f"{API_URL}/audio/voices",
        headers={"Authorization": f"Bearer {os.environ['SQX_API_KEY']}"},
        timeout=30,
    )
    r.raise_for_status()
    return r.json().get("voices", [])


if __name__ == "__main__":
    for v in voices():
        print(v.get("id"), v.get("language", ""), sep="\t")
