# zTTS-Kokoro 平台与编译器兼容性

## 规范摘要

- 项目定位：Kokoro-82M v1.1 多语言 ONNX（sherpa-onnx CPU）单后端 TTS 服务 + LingoFuse（App `TTS`，端点 `ipc:tts`）+ Pascal 客户端与命令行 Demo + 独立模型下载器。
- 实现语言：Python 3（服务 `tts_lf_service.py` 与 `src/ttslf/`，标准库 + `vendor/lingofuse`；实测控制进程 Python 3.14.7，worker Python 3.11 虚拟环境 + `sherpa-onnx==2.0.4`），Object Pascal（`clients/pascal/` + FPC 3.2.2 Demo），Python 标准库下载器，PowerShell 脚本。
- 兼容性分级：L1 运行级验证；L2 编译级验证；L3 源码可用未实测；L4 不支持。

## 已验证环境（L1）

- **Windows x64 — 服务端**：Python 3.14.7 运行 `tts_lf_service.py --engines`、`--selftest --engine kokoro`，返回 `ok: true`；`--engines` 仅 1 个引擎 `kokoro`（python_ok=true、model_ok=true）。
- **Windows x64 — Kokoro worker**：Python 3.11 + `sherpa-onnx==2.0.4` + numpy 2.4.6 + soundfile 0.14.0；模型 `kokoro-multi-lang-v1_1`；CPU 24 kHz；本次交付自检 28 字合成 3.277 秒 WAV、`synth_s=0.948`、RTF 0.289；Pascal Demo 合成 5.709 秒、`synth_s=1.703`、RTF 0.298（GPU 环境（CUDA），2026-12-22）。
- **Windows x64 — Pascal demo（FPC 3.2.2）**：编译 exit 0；`_1510_ZTTS_Kokoro_CLI.exe --auto` 10/10 PASS，exit 0，覆盖服务拉起/附着、连接、`tts.info`、`tts.list_engines`、`tts.list_voices`、Kokoro 合成（RIFF/WAVE 校验）、未知引擎错误码、空文本错误码、worker ready、停止服务。证据在 `source-data/demo/`。
- **任意系统 — 模型下载器**：`download_models.py` 仅用 Python 标准库；在 Windows x64 的全新空目录从 `PassByYou888/tts-lf-kokoro` 下载 376/376 文件 406.8 MB 并 SHA256 校验通过；`--check --hash` 通过。

## 未验证或明确不支持

- Linux、macOS、ARM 等平台未编译、未运行；LingoFuse 原生库与 Z 系 Pascal 单元需按平台另行提供。
- Delphi 运行期：未验证，本仓库只提供 FPC 3.2.2 实测记录。
- 仅 Kokoro 单后端；无 GPU 推理验收；不包含其它 TTS 后端。
- 无图形界面；Demo 只有命令行自检。
- 长文本切分、参考音频克隆未实现。

## 构建链与运行环境

- 控制进程：Python 3.10+（实测 3.14.7），无第三方包；`vendor/lingofuse` 绑定 4 个原生 DLL（`LingoFuse64.dll`、`z_ipc_64.dll`、`mimalloc64.dll`、`mimalloc-redirect.dll`，由 `scripts/fetch_runtime.ps1` 复制，不入 Git）。
- Worker：Python 3.11 虚拟环境，依赖锁定在 `requirements/engine-kokoro-py311.txt`；`config/service.json` 的 `python` 指向 `${TTS_LAB_ROOT}/envs/sherpa/Scripts/python.exe`。
- Pascal Demo：Lazarus 4.8 / FPC 3.2.2，`scripts/build_pascal_demo.ps1` 调用 `fpc.exe -Mdelphi`，链接 `clients/pascal/`、Z 核心库与 LingoFuse Pascal 绑定。
- 模型文件：`config/models.json` 固定 376 个运行文件的大小与 SHA256，排除 ModelScope README 模型卡；默认源为 `PassByYou888/tts-lf-kokoro`。
