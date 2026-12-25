# Third-Party Notices

zTTS-Kokoro 自有代码与文档（`tts_lf_service.py`、`src/ttslf/`、`clients/pascal/` 的 `TTS.*.pas` 与 demo、`scripts/`、`docs/`）以 Apache-2.0 发布，见 `LICENSE`。本仓库派生自 TTS-LF 0.1.0 的单后端（Kokoro）运行部件，并复制自作者的 `TTSPascal_Demo` 进行单后端改编。

## 1. 随仓库包含的第三方源码

- **LingoFuse Python 绑定 `vendor/lingofuse/`**：来源 LingoFuse 项目（作者 `<lingofuse-root>\py\lingofuse`），许可 MIT（Copyright (c) 2026 老张），仅 Python 源码，供服务进程调用 LingoFuse 原生 DLL；未修改。许可证原文见 `LICENSES/lingofuse-MIT.txt`。
- **Pascal 侧 LingoFuse 绑定 `clients/pascal/lingofuse_import.pas`、`lingofuse_helper.pas`**：同上，MIT。
- **Pascal 客户端与 Demo 单元 `clients/pascal/TTS.*.pas` 与 `demos/pascal/_1510_ZTTS_Kokoro_CLI/ztTTS_Kokoro_demo_cli.lpr`**：来自本项目的 TTS-LF / TTSPascal_Demo（Apache-2.0，作者），已按单后端 Kokoro 改编（去掉 MeloTTS 与 8 引擎断言，改为 10 项单引擎检查，demo 编号 1510）。

## 2. 不随仓库分发的二进制与模型

- **LingoFuse 原生运行时**：`LingoFuse64.dll`、`z_ipc_64.dll`、`mimalloc64.dll`、`mimalloc-redirect.dll`；由 `scripts/fetch_runtime.ps1` 从本机 LingoFuse 发行目录复制，不进入 Git。LingoFuse 为 MIT；mimalloc 为 MIT（https://github.com/microsoft/mimalloc）。
- **Kokoro-82M v1.1 多语言 ONNX 模型包**：上游为 k2-fsa/sherpa-onnx 发行包 `kokoro-multi-lang-v1_1.tar.bz2`（https://github.com/k2-fsa/sherpa-onnx/releases/tag/tts-models ）；Kokoro 项目 https://github.com/hexgrad/kokoro ，代码许可 Apache-2.0；模型包内 `LICENSE` 为 Apache-2.0，原文见 `LICENSES/kokoro-model-pack-LICENSE.txt`。模型包含 espeak-ng 音素化数据（GPL-3.0），由 sherpa-onnx 运行时在进程内使用；本仓库不再分发 espeak-ng 源码。
- **默认下载源**：独立 ModelScope 仓库 `PassByYou888/tts-lf-kokoro`（https://www.modelscope.cn/models/PassByYou888/tts-lf-kokoro ），仅作国内镜像收集，不主张对第三方模型权重的新增版权；再次分发须保留上游许可与归属。
- **模型下载器**：`download_models.py` 与 `scripts/download_models.py` 仅用 Python 标准库，清单 `config/models.json` 记录每个运行文件的字节数与 SHA256。

## 3. 第三方运行依赖（未随仓库分发）

- `sherpa-onnx==2.0.4`、`sherpa-onnx-core==2.0.4`（Apache-2.0，https://github.com/k2-fsa/sherpa-onnx ），`numpy==2.4.6`（BSD-3-Clause），`soundfile==0.14.0`（BSD-3-Clause），完整 19 项见 `requirements/engine-kokoro-py311.txt`。
- Python、Lazarus/FPC、Z 系核心库（Z.Core 等）各自遵循其上游许可；Z 系核心库完整源码副本随仓库内嵌于 demos\pascal\zcore；本仓库不随 Git 分发 FPC 编译器。
- PowerShell 脚本用于复制运行时与编译 Demo，仅依赖 Windows PowerShell。

## 4. 备注

- 若将模型或其镜像用于商业产品，请按上游 Kokoro/sherpa-onnx/espeak-ng 许可自行核对义务；Apache-2.0 与 GPL-3.0 的注意义务见 `LICENSES/` 原文。
