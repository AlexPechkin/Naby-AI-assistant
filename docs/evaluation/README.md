# Naby and agent evaluation

**Build 104 preview** · [The public release is 103](https://github.com/AlexPechkin/Naby-AI-assistant/releases/tag/v2026.12.12.3). The sample data and verifier are available here. The Naby adapters need build 104. You can [try a manual file check](../demo/index.html) with the public version today.

## Connect an editor

[Agent Client Protocol](https://agentclientprotocol.com/protocol/initialization) lets the editor start Naby as a local stdio process. Type `/acp` in Naby for the Python path and launch arguments. Set the workspace to the exact local directory opened by your editor. Use a separate directory for each project.

- For text chat, pass only `--workspace` and its absolute path after the script name.
- To evaluate a file, also pass `--input source.txt --output total.txt`. Place a copy of the [sample](harbor-total/environment/source.txt) in the workspace. Ask the agent to read the input and write just the number after Total. An existing output is preserved. Move it before a second run.
- This profile uses a local GGUF and CPU runtime. One active session per process, one turn at a time. Text chat keeps the last eight messages. File tasks start with fresh instructions. At most one named input and one new output. Use UTF-8 txt, md, csv or json files up to 64 KiB.
- No arbitrary terminal, additional directories, external MCP servers or image prompts. Clients can cancel a turn. Creating a new session drops the previous conversation.

## Run a file task without Docker

Type `/harbor` in Naby for the installed path. Prepare a dedicated Python 3.12 environment. The optional [Harbor](https://docs.harborframework.com/agents/custom-agents) adapter uses the [ACP Python SDK](https://github.com/agentclientprotocol/python-sdk). The ACP agent itself runs with the Naby runtime.

From this directory, in the environment you created, run the following commands. Replace the Naby path with the absolute path on your machine.

```sh
python -m pip install harbor==0.28.0 agent-client-protocol==1.1.0
python -X utf8 -I "/path/to/NABY/naby_harbor.py" --language en --input harbor-total/environment/source.txt --expected expected.txt --instruction "Read source.txt and save just the number after Total to total.txt."
```

The check passes only if the result is 898. The verifier ignores a UTF-8 BOM, line-ending differences and one final newline. It does not share the expected file with the model. The JSON report includes the loaded model, tools, elapsed time, SHA-256, readback status and match. Try changing the expected file to 899 without changing the source. The check should report a mismatch and exit with code 1.

## Use a container

[harbor-total](harbor-total) is a Harbor task with a Dockerfile and a separate verifier. For a trusted container setup, put the installed Naby directory on the Python import path of the dedicated environment. The proposed command is `harbor run --path harbor-total --agent naby_harbor:NabyAgent`. The external agent transfers only /app/source.txt and /app/total.txt. The model runs on the host.

On Windows we exercised the Harbor SDK task loader, agent factory, ACP subprocess, file transfers and verifier using a local files-only environment. The Docker path still needs a container run. These examples test file handling on small inputs. They are not a leaderboard score.
