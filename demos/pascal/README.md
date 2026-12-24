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

## Lazarus + FPC 原生 GUI Demo（5 个）
除命令行 Demo 外，本仓库提供 5 个独立的 Lazarus / FPC（LCL）图形界面 Demo。全部遵循 Z 系标准化 Windows UI 工艺：
- 每个窗体由完整的 `.lfm` 窗体设计文件与 `.pas`（仅事件/业务逻辑）成对组成，不在代码里批量 `Create` 标准 LCL 控件。
- 界面正文不小于 12pt，窗口顶部写明「用途」与「点击路径」。
- 5 个程序共用 `demos\pascal\common\TTSGui.Core.pas`（服务管理/合成封装），通过统一的 LingoFuse `ipc:tts` 协议访问本仓库唯一引擎 `kokoro`。
- 源码与 Lazarus 工程位于 `demos\pascal\_<编号>_...\`，编译出的 exe 位于 `demos\pascal\Binary\`；运行需同级放置 4 个 LingoFuse 原生 DLL。
- 每个程序都支持 `--auto`（自动执行并写 `_result.json` / `_run.log`）和 `--shot`（自动截取窗口图到工程目录 `_screen.png`）。

- **1600 `_1600_ZTTS_Kokoro_Studio`** — 用途：在线单句语音合成工作台：输入文本、选择音色、拖动语速，点击合成并试听、播放、打开输出目录。 点击路径：输入文本（或保留示例）→ 选音色、调语速 → [合成并试听] → [播放] 试听 / [打开目录] 自动模式：--auto 自动按同样流程合成示例文本并写出结果、日志和截图
- **1601 `_1601_ZTTS_Kokoro_Presets`** — 用途：6 个内置配音场景（产品发布、科技快讯、睡前故事、短视频开场、客服问候、教学片段），切换场景自动填充可编辑文案，一键生成。 点击路径：左侧选场景 → 选音色、调语速 → 可改右侧文案 → [生成本地配音] → [播放上次结果] / [打开输出目录] 自动模式：--auto 自动选择首个预设并生成
- **1602 `_1602_ZTTS_Kokoro_Batch`** — 用途：多行批量合成：每行文本生成一个独立 WAV，右侧实时显示任务队列与日志。 点击路径：左侧每行输入一条文案 → 选音色、调语速 → [开始批量合成] → 查看右侧队列/日志 → [播放最后一条] / [打开输出目录] 自动模式：--auto 自动跑内置示例队列
- **1603 `_1603_ZTTS_Kokoro_Voices`** — 用途：列出引擎全部可用音色（标记默认音色），逐个试听并显示音色/服务详情。 点击路径：左侧选择音色 → 右侧修改试听样本文本 → [试听所选音色] → [播放上次试听] / [打开输出目录] 自动模式：--auto 自动选择默认音色试听一次
- **1604 `_1604_ZTTS_Kokoro_Diag`** — 用途：对仓库 LingoFuse 服务做 8 项端到端自检（service_ready、client_connect、ping、tts_info、engine_present、list_voices、synth_roundtrip、engine_ready）。 点击路径：[运行全部自检] → 查看左侧逐项 PASS/FAIL → 右侧查看服务信息 → 可点 [Ping 服务] 单独探测 自动模式：--auto 自动执行 8 项检查并输出结果、日志和截图

### 运行示例

```powershell
$env:TTS_LAB_ROOT = '<data-root>'
$env:TTS_LF_PYTHON = '<Python>\python.exe'
.\demos\pascal\Binary\_1600_ZTTS_Kokoro_Studio.exe --auto --shot
.\demos\pascal\Binary\_1601_ZTTS_Kokoro_Presets.exe --auto --shot
.\demos\pascal\Binary\_1602_ZTTS_Kokoro_Batch.exe --auto --shot
.\demos\pascal\Binary\_1603_ZTTS_Kokoro_Voices.exe --auto --shot
.\demos\pascal\Binary\_1604_ZTTS_Kokoro_Diag.exe --auto --shot
```

### 构建

```powershell
pmmake demos\pascal\pmmake.pms --mode=Release
# 或单个工程：
lazbuild.exe demos\pascal\_1600_ZTTS_Kokoro_Studio\_1600_ZTTS_Kokoro_Studio.lpi
```

需要 Lazarus 4.8 / FPC 3.2.2、Z 核心 Pascal 单元与 LingoFuse Pascal 绑定（见 `clients\pascal`）。

