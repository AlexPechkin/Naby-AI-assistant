# Naby in an editor and in Harbor

[Build 104](https://github.com/AlexPechkin/Naby-AI-assistant/releases/tag/v2026.12.13.3) adds local text sessions and file tasks. [Install Naby](https://neuralaibaby.tech/download.html), run the built-in updater and configure a local GGUF model and CPU runtime. The [manual file check](../demo/index.html) also works without an editor.

## Connect an editor

[Agent Client Protocol](https://agentclientprotocol.com/protocol/initialization) lets the editor start Naby as a local stdio process. Type `/acp` in Naby for the Python path and launch arguments. Set the workspace to the exact local directory opened by your editor. Use a separate directory for each project.

- For text chat, pass only `--workspace` and its absolute path after the script name.
- To evaluate a file, also pass `--input source.txt --output total.txt`. Place a copy of the [sample](harbor-total/environment/source.txt) in the workspace. Ask the agent to read the input and write just the number after Total. An existing output is preserved. Move it before a second run.
- One active session per process, one turn at a time. Text chat keeps the last eight messages. File tasks start with fresh instructions. At most one named input and one new output. Use UTF-8 txt, md, csv or json files up to 64 KiB.
- No arbitrary terminal, additional directories, external MCP servers or image prompts. Clients can cancel a turn. Creating a new session drops the previous conversation.

### Neovim with CodeCompanion

Save [naby.lua](naby.lua) in your own Neovim configuration folder as `lua/naby.lua`. Use the Python and script paths from `/acp`. Choose a fixed, trusted workspace matching the editor's current directory. Here is an example entry for your existing CodeCompanion setup.

```lua
local naby = require("naby")({
  python = "C:/path/to/python.exe",
  script = "C:/path/to/NABY/naby_acp.py",
  workspace = "C:/projects/naby-example",
  input = "source.txt",
  output = "total.txt",
  language = "en",
})
require("codecompanion").setup({
  adapters = { acp = { naby = naby } },
  interactions = { chat = { adapter = { name = "naby" } } },
})
```

Open `:CodeCompanionChat` in the workspace. Remove the input and output options for chat only. Do not copy model weights into the project.

## Run a file task without Docker

Type `/harbor` for the installed path. Prepare a dedicated Python 3.12 environment. The optional [Harbor](https://docs.harborframework.com/agents/custom-agents) adapter uses the [ACP Python SDK](https://github.com/agentclientprotocol/python-sdk). The ACP agent itself runs with the Naby runtime.

From this directory in your dedicated environment, replace the Naby path and run these commands.

```sh
python -m pip install harbor==0.28.0 agent-client-protocol==1.1.0
python -X utf8 -I "/path/to/NABY/naby_harbor.py" --language en --input harbor-total/environment/source.txt --expected expected.txt --instruction "Read source.txt and save just the number after Total to total.txt."
```

The check passes only if the result is 898. The verifier ignores a UTF-8 BOM, line-ending differences and one final newline. The model does not receive the expected file. The report includes the loaded model, tools, elapsed time, SHA-256, readback status and match. Try changing the expected file to 899 without changing the source. The check should report a mismatch and exit with code 1.

## Test a container

[harbor-total](harbor-total) contains a Dockerfile and a separate verifier. For a trusted container setup, put the installed Naby directory on the Python import path of the dedicated environment. A standard Harbor invocation is `harbor run --path harbor-total --agent naby_harbor:NabyAgent`. The external agent transfers only /app/source.txt and /app/total.txt. The model runs on the host.

### What we tested on build 104

| Test | Observation |
|---|---|
| Headless Neovim 0.13.0 with CodeCompanion 20.5.0 on Windows | The editor opened a session, received a file receipt and displayed the right SHA-256 for the result 48721. Closing the editor released the local model. |
| Harbor 0.28.0 with Docker Engine 28.5.2 | We built the sample Dockerfile, ran the task with networking disabled, transferred files with a custom Harbor environment over a virtual serial port and ran the verifier inside the container. |
| Positive and negative controls | The verifier awarded 1 for 898 and 0 for 899. We restored the original result and checked the bytes again. |

The tests used LFM3-1.7B-Q4_K_M on CPU. The Docker test exercised the Harbor SDK and Naby adapter. The default Docker Compose provider and other editors were outside this test.
