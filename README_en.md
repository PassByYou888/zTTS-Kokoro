# zTTS-Kokoro

> **Z-series open-source navigation**: this project is part of the Z-series open-source ecosystem. Project entry [zpascal.net/capabilities.html?cat=voice](https://zpascal.net/capabilities.html?cat=voice) · Capability and download overview [zpascal.net](https://zpascal.net/) · Desktop workbench [Z-Studio](https://zpascal.net/zstudio.html) · GitHub [@PassByYou888](https://github.com/PassByYou888) · Feedback [Issues](https://github.com/PassByYou888/zTTS-Kokoro/issues)

> Chinese version: [README.md](README.md) | English version: [README_en.md](README_en.md)

> **Development philosophy: human-centered, AI-assisted.** All of Lao Zhang's projects follow this principle: without AI, people can still competently take over and continue the existing development. For example, you can take a repository's code and carry on development completely independently of AI, relying on the source code, documentation and standard engineering workflows; AI is a force that accelerates development, not a barrier to taking over a project.

**Standalone single-backend text-to-speech (TTS) project: Kokoro-82M v1.1 multilingual ONNX (sherpa-onnx, CPU) + LingoFuse service + Pascal client and CLI demo.**

The zTTS series splits every TTS backend into an independently downloadable, runnable and publishable open-source project. This is project 1 of the series: `zTTS-Kokoro`, containing only the Kokoro backend. By default it downloads its model from the independent ModelScope repository `PassByYou888/tts-lf-kokoro`.

---

## Features

- Single-engine Python service: `tts_lf_service.py` exposes App `TTS` (endpoint `ipc:tts`) over LingoFuse and registers only the `kokoro` engine.
- Kokoro-82M v1.1 multilingual ONNX pack: 103 speakers, 24 kHz, Chinese/English/Japanese and more, CPU inference with no GPU required.
- Standalone model downloader: `download_models.py` (Python standard library only) reads `config/models.json` and downloads 376 runtime files (406.8 MB) from `PassByYou888/tts-lf-kokoro`, with size verification, SHA256 verification and `.part` resume support.
- Pascal client and CLI demo: `clients/pascal/` contains the Pascal units; `demos/pascal/_1510_ZTTS_Kokoro_CLI/ztTTS_Kokoro_demo_cli.lpr` is copied from `TTSPascal_Demo` and adapted into a 10-check single-backend self-test.
- Verified on Windows x64: compiled with FPC 3.2.2; `_1510_ZTTS_Kokoro_CLI.exe --auto` returned 10/10 PASS on GPU environment (CUDA); a clean download from ModelScope verified 376/376 files with SHA256.

---

## Quick start (Windows x64)

```powershell
cd <repo>
$env:TTS_LAB_ROOT = (Join-Path (Get-Location) 'data')
python scripts\download_models.py --hash
python scripts\download_models.py --check --hash
python -m venv "$env:TTS_LAB_ROOT\envs\sherpa"
& "$env:TTS_LAB_ROOT\envs\sherpa\Scripts\python.exe" -m pip install -r requirements\engine-kokoro-py311.txt
python -X utf8 tts_lf_service.py --selftest --engine kokoro --text "Hello from zTTS-Kokoro."
powershell -ExecutionPolicy Bypass -File scripts\fetch_runtime.ps1 -Source <lingofuse-root>\Binary
powershell -ExecutionPolicy Bypass -File scripts\build_pascal_demo.ps1
$env:TTS_LF_PYTHON = '<Python>\python.exe'
.\demos\pascal\Binary\_1510_ZTTS_Kokoro_CLI.exe --auto
```

- Control process: any Python 3.10+ (tested with 3.14.7), standard library only plus the vendored `vendor/lingofuse`.
- Worker: Python 3.11 virtual environment with `requirements/engine-kokoro-py311.txt` (`sherpa-onnx==2.0.4`, numpy 2.4.6, soundfile 0.14.0).
- Build chain: Lazarus 4.8 / FPC 3.2.2, Z core Pascal units, LingoFuse Pascal bindings; four LingoFuse native DLLs are fetched by script and ignored by Git.
- Expected demo result: `RESULT: 10/10 PASS`, with result JSON/log written next to the exe. Evidence lives under `source-data/`.

---

## Model and upstream

- Model: Kokoro-82M v1.1 multilingual ONNX pack (`kokoro-multi-lang-v1_1.tar.bz2` from k2-fsa/sherpa-onnx releases). Upstream: https://github.com/hexgrad/kokoro and https://github.com/k2-fsa/sherpa-onnx . License: Apache-2.0 (espeak-ng data is GPL-3.0).
- ModelScope mirror used by default: https://www.modelscope.cn/models/PassByYou888/tts-lf-kokoro
- Model weights and LingoFuse native DLLs are not distributed in Git.

---

## Scope and license

- Verified only on Windows x64; Linux, macOS and ARM are untested.
- Single backend only (Kokoro via sherpa-onnx CPU); CLI demo plus eight Lazarus + FPC (LCL) desktop GUI demos (5 core workbenches + 3 showcase roles) with real window screenshots; see `demos/pascal/README.md`.
- Project code and docs are Apache-2.0 (see `LICENSE`); third-party notices are in `THIRD_PARTY_NOTICES.md` and `LICENSES/`.

---

## Dependencies

- This repository is a standalone project and declares no mandatory dependency on other repositories in the family; toolchains, third-party components, models and other build/runtime requirements are described in the corresponding sections above.

---

## Technology Systems

Classified by source files:

- Audio Codec & Speech (S16)
- Cross-Language RPC & Distributed Systems (S07)
- AI (S17)

---

## Code Statistics

- Code lines (non-empty, non-comment): 23,723
- Physical lines: 31,049
- Code files: 66
- Language breakdown: Python 18,384 (77.5%); Pascal 5,182 (21.8%); Shell/Bat/PS 157 (0.7%)
- Counting rules: code lines are non-empty, non-comment lines; binaries and form/project descriptor files are excluded.

---

## Hypothetical AI Regeneration Cost Estimate

> Note: This repository was not necessarily written entirely by AI; much of the code may be human-written. The figures below are only a hypothetical budget for regenerating the entire codebase with AI from scratch, not actual expenses. Based on December 2026 API list prices (1 USD ≈ 7.1 CNY), assuming daytime work (no DeepSeek off-peak discount) and, based on statistical estimates, an average of 3 or more failed attempts per project; here we conservatively assume 3 failures (1 success + 3 failed retries = 4 attempts in total), with 5x source tokens for input and 2x for output per attempt, excluding caching and Batch discounts.
>
> No project is conjured out of thin air: every project is built through repeated failures, setbacks, and retries, which is the normal way an AI agent develops software. Before agents and the AI era became mainstream, the author also frequently overturned his own designs and architectures; each overturn was a step forward, and each overturn meant starting over from scratch. Traces of this evolution can be seen in projects such as ZServer4D and in the path from ZNet to ZNetV2.

- Source size: about 353,660 tokens (estimated at 3.34 characters/token)
- Estimated token consumption: about 7,073,200 input tokens, about 2,829,280 output tokens
- DeepSeek (deepseek-v4-pro daytime): about ¥140 ($19.73)
- Claude (Claude Sonnet 5.5/5.6): about ¥301 ($42.44)
- GPT (GPT-6.2 Sol): about ¥301 ($42.44)

---

## Lazarus GUI demos (8, distinct showcase themes)

Besides the CLI self-test, this repository ships eight Lazarus + FPC (LCL) native Windows GUI demos under the **Kokoro Storybook** theme, all using the same LingoFuse `TTS` / `ipc:tts` endpoint:

- `_1600_ZTTS_Kokoro_Studio` (Story Voice Desk): Single-sentence voice workbench
- `_1601_ZTTS_Kokoro_Presets` (Scene Cards): Scene preset deck
- `_1602_ZTTS_Kokoro_Batch` (Chapter Queue): Batch reading queue
- `_1603_ZTTS_Kokoro_Voices` (Narrator Casting): Voice audition room
- `_1604_ZTTS_Kokoro_Diag` (Engine Health): Engine health station
- `_1640_ZTTS_Kokoro_Story` (Storyboard Sequencer): Storyboard sequencer
- `_1641_ZTTS_Kokoro_PhrasePad` (Phrase Palette): Phrase palette
- `_1642_ZTTS_Kokoro_Teleprompter` (Cue Prompter): Cue prompter

Every form is a real `.lfm` design file paired with `.pas` event/business code (no batch creation of standard controls in code), body text >= 12pt, and purpose plus click path are printed at the top of each window. Each program supports `--auto` and `--shot`. See `demos/pascal/README.md` for click paths, run/build commands and `demos/pascal/LEDGER.md` for the id ledger.

## About the author

**Lao Zhang (QQ: 600585)** — independent developer (PassByYou888), maintaining the Z-family open-source projects. Projects and feedback: <https://github.com/PassByYou888>.

<!-- ZMODELS:START -->
## Available Models (ModelScope PassByYou888)

The local models used by this project are hosted by [PassByYou888](https://www.modelscope.cn/organization/PassByYou888) on ModelScope (4 applicable models). See [MODELS.md](MODELS.md) for each model's role in this project, upstream origin, license and download command. Web archive: [zpascal.net/models.html](https://zpascal.net/models.html).

Applicable models: `moss-tts-nano-100m`, `vibevoice-1.5b`, `moss-ttsd-v0.5`, `step-audio-tts-3b`
<!-- ZMODELS:END -->
