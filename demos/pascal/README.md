# _1510_ZTTS_Kokoro_CLI — zTTS-Kokoro 的 Pascal 命令行 Demo

本 Demo 复制自 `TTSPascal_Demo` 的 `_1500_TTS_CLI`（`tts_demo_cli.lpr`），按 zTTS-Kokoro 单后端项目改写：

- 程序名与输出文件名改为 `_1510_ZTTS_Kokoro_CLI`。
- 删除 MeloTTS 合成检查；`info` 与 `list_engines` 断言从 `>= 8` 改为 `>= 1`；`workers_ready` 只检查 `kokoro=ready`。
- 默认文本改为 zTTS-Kokoro 单后端服务测试句。

## 用法

```powershell
$env:TTS_LAB_ROOT = '<tts-workspace>'      # 示例：已有模型与 venv 的数据根目录
$env:TTS_LF_PYTHON = '<Python>\python.exe'
.\_1510_ZTTS_Kokoro_CLI.exe --auto
.\_1510_ZTTS_Kokoro_CLI.exe --synth --engine=kokoro --text="你好，世界"
```

- `--auto` 执行 10 项自检：`service_ready`、`client_connect`、`info`、`list_engines`、`list_voices_kokoro`、`synth_kokoro`、`error_unknown_engine`、`error_empty_text`、`workers_ready`、`service_stopped`。
- 结果写入 `_1510_ZTTS_Kokoro_CLI_result.json` 与 `_1510_ZTTS_Kokoro_CLI_run.log`，WAV 输出到服务 `out_dir`。
- 实测（2026-12-22，GPU 环境（CUDA））：`RESULT: 10/10 PASS`，exit 0；证据在 `source-data/demo/`。

## 编译

见仓库 `scripts/build_pascal_demo.ps1` 与 `docs/BUILD_AND_RUN.md`。需要 FPC 3.2.2、Z 核心 Pascal 单元与 LingoFuse Pascal 绑定；exe 同级需放 4 个 LingoFuse 原生 DLL（`scripts/fetch_runtime.ps1` 可复制）。
