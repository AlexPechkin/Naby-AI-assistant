<p align="center"><img src="assets/banner.svg" alt="Naby — AI made simple" width="100%"></p>

<p align="center">
  <a href="https://neuralaibaby.tech/download.html"><img alt="Naby" src="https://img.shields.io/badge/Naby-download-11524e"></a>
  <img alt="Windows · macOS · Linux" src="https://img.shields.io/badge/Windows%20·%20macOS%20·%20Linux-supported-2bb3a3">
  <a href="professions"><img alt="140 professions" src="https://img.shields.io/badge/professions-140-e8a33d"></a>
  <a href="https://boosty.to/neuroaibaby/donate"><img alt="Support on Boosty" src="https://img.shields.io/badge/❤%20support-Boosty-f15f2c"></a>
  <a href="LICENSE.md"><img alt="License" src="https://img.shields.io/badge/license-Naby%20%2B%20NPL--1.0-555"></a>
</p>

<p align="center"><b>English</b> · <a href="README.ru.md">Русский</a> · <a href="README.zh.md">中文</a></p>

---

## Naby · A desktop agent harness for local and cloud models

Ask Naby to read a document, calculate a value and save the result. Inspect which tools ran and open the file it produced. Choose a model for each role or keep the task on a local model.

### Try one task with a local model

1. [Download Naby](https://neuralaibaby.tech/download.html). Set up a compatible local model, then enable local-only mode.
2. [Download the offline file checker](https://raw.githubusercontent.com/AlexPechkin/Naby-AI-assistant/main/docs/demo/index.html) and save it as index.html. In the browser, use Save Page As if you see the source code. Open it locally. It generates a two-line sample and a prompt.
3. Give the sample and prompt to Naby. Drop the resulting file into the checker. Change the sample values and try again. A chat answer alone cannot pass the file check.

The check runs in your browser. It validates one filename and one value. It cannot certify the model, tool history or network isolation.

Use the [official download page](https://neuralaibaby.tech/download.html) for installers. The [signed update feed](https://neuralaibaby.tech/naby/update-v3.json) identifies the current application update. The update feed and the installer version may differ.

Naby is proprietary desktop software. The profession packages have a [separate license](LICENSE.md#part-b--naby-professions-license-10). See the verified and in-progress folders below before choosing a workflow.

[Try the Harbor task and see the ACP setup](docs/evaluation/) · Build 104 preview. The current public release is [build 103](https://github.com/AlexPechkin/Naby-AI-assistant/releases/tag/v2026.12.12.3).

## Download

| | Installer | |
|---|---|---|
| 🪟 **Windows 10 / 11** | [**Naby_Setup.exe**](https://neuralaibaby.tech/naby/dl.php?f=win) | Run it and click *Next* — Python and everything else are included |
| 🍎 **macOS 11+** | [**Naby_mac.zip**](https://neuralaibaby.tech/naby/dl.php?f=mac) | Unzip and drag *Naby.app* to *Applications* |
| 🐧 **Linux** | [**Naby_Install_Linux.sh**](https://neuralaibaby.tech/naby/dl.php?f=linux) | `bash Naby_Install_Linux.sh` |

[Installer downloads](https://neuralaibaby.tech/download.html) · [GitHub releases](../../releases)

## First five minutes

1. **Install and launch** — Naby asks your language right away.
2. **Pick a profession** (or skip it) — Naby looks at your computer and suggests models and programs for it.
3. **Just write** what you need. Commands help: `help`, `speed test`, `what did you do today`, `helpers`.

## Professions — open for everyone

Naby itself is the author's work, but **professions are open**: you may improve them, create new ones, change and share them under the [Naby Professions License 1.0](LICENSE.md#part-b--naby-professions-license-10).

| Folder | What's inside |
|---|---|
| [`professions/verified`](professions/verified) | ✅ **Ready and verified** by the Naby author — profile plus a calculation package with tests (10) |
| [`professions/in-progress`](professions/in-progress) | 🛠 **In progress** — the profile is ready, the package is not verified yet (130). Improve them! |
| [`professions/_template`](professions/_template) | A package template on the shared base `profbase` — start a new profession here |

- **How professions work and plug into Naby** → [docs/professions/HOW_IT_WORKS.md](docs/professions/HOW_IT_WORKS.md)
- **How to make your own and send it** → [docs/professions/CONTRIBUTING.md](docs/professions/CONTRIBUTING.md)
- **Try your profession right away:** tell Naby `install profession https://github.com/you/your-repo` — it checks it and installs it as a community profession.

The best submissions are checked by the author and shipped in the next Naby release.

## License

- **Naby (the program)** — free for personal use; work and business need a [commercial license](https://neuralaibaby.tech/commercial.html). Full text: [License Agreement](https://neuralaibaby.tech/license-en.html).
- **Professions** (`professions/`, `docs/`, `tools/`) — [Naby Professions License 1.0](LICENSE.md#part-b--naby-professions-license-10): change, create and share freely, keep the attribution.

## Links

📖 [Wiki](../../wiki) · 🌐 [Website](https://neuralaibaby.tech) · 💼 [Commercial license](https://neuralaibaby.tech/commercial.html) · ❤️ [Support the project](https://boosty.to/neuroaibaby/donate) · 📜 [Patents](https://neuralaibaby.tech/patents.html) · ✉️ solpvo.tech@gmail.com

<p align="center"><sub>© 2026 Aleksei Pechkin · Naby — short for NeyroAIBaby</sub></p>
