// Synthesize one sentence with the Sqlrillex Voice API.
package main

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"os"
)

const apiURL = "https://api.sqlrillex.com/v1"

type speechRequest struct {
	Model string `json:"model"`
	Voice string `json:"voice"`
	Input string `json:"input"`
}

func main() {
	key := os.Getenv("SQX_API_KEY")
	if key == "" {
		fmt.Fprintln(os.Stderr, "set SQX_API_KEY")
		os.Exit(2)
	}
	body, _ := json.Marshal(speechRequest{"sqx-voice-1", "tarn", "Your nightly load finished."})
	req, _ := http.NewRequest("POST", apiURL+"/audio/speech", bytes.NewReader(body))
	req.Header.Set("Authorization", "Bearer "+key)
	req.Header.Set("Content-Type", "application/json")
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		msg, _ := io.ReadAll(resp.Body)
		fmt.Fprintf(os.Stderr, "%s: %s\n", resp.Status, msg)
		os.Exit(1)
	}
	out, _ := os.Create("out.wav")
	defer out.Close()
	io.Copy(out, resp.Body)
}
