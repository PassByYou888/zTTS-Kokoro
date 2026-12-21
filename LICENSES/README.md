# 第三方许可证原文（LICENSES/）

- `zTTS-Kokoro-Apache-2.0.txt`：本项目代码与文档的 Apache-2.0 原文（与仓库根 `LICENSE` 相同）。
- `Kokoro-Apache-2.0.txt`：Kokoro 上游代码（https://github.com/hexgrad/kokoro ）Apache-2.0 原文。
- `sherpa-onnx-Apache-2.0.txt`：sherpa-onnx 上游代码（https://github.com/k2-fsa/sherpa-onnx ）Apache-2.0 原文。
- `kokoro-model-pack-LICENSE.txt`：Kokoro-82M v1.1 多语言 ONNX 模型包内 `LICENSE`（Apache-2.0）原文。
- `lingofuse-MIT.txt`：LingoFuse（Python 与 Pascal 绑定）MIT 许可证原文（Copyright (c) 2026 老张）。

模型权重与 LingoFuse 原生 DLL 不随 Git 仓库分发；模型从 ModelScope `PassByYou888/tts-lf-kokoro` 下载，DLL 由 `scripts/fetch_runtime.ps1` 从本机 LingoFuse 目录复制。详见 `THIRD_PARTY_NOTICES.md`。
