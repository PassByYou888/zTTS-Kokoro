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

## Lazarus + FPC 原生 GUI Demo（8 个 · 差异化主题）

除命令行 Demo 外，本仓库提供 8 个独立的 Lazarus / FPC（LCL）图形界面 Demo，统一主题为 **Kokoro Storybook**。

- 8 个 Demo 共用同一套 LingoFuse `TTS` / `ipc:tts` 端点、`TTSGui.Core.pas` 与共同的 `.lfm` + `.pas` 开发路线，但视觉主题、配色、渐变页头装饰、布局和功能各不相同：5 个基础工作台（Studio / Presets / Batch / Voices / Diag）+ 3 个本仓专属展示角色（Story, PhrasePad, Teleprompter）。
- 每个窗体都是完整的 `.lfm` 设计文件 + 仅含事件/业务代码的 `.pas` 成对实现；用文本编辑 `.lfm` / `.pas`，再编译、运行、截图、修正，不依赖 IDE 设计器，也不在运行时批量创建标准控件。
- 界面正文不小于 12pt；窗口顶部写明品牌、用途与点击路径；所有用户可见路径只展示文件名。
- 源码与 Lazarus 工程位于 `demos\pascal\_<编号>_...\`，exe 在 `demos\pascal\Binary\`；支持 `--auto` 自动执行并写 `_result.json` / `_run.log`，`--shot` 截取窗口图到工程目录 `_screen.png`。

- **`_1600_ZTTS_Kokoro_Studio`（绘本朗读创作台 / Story Voice Desk）** — 【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 主创作台，围绕 kokoro 单引擎完成一次可回放的语音合成。点击路径：1. 选音色并调节语速；2. 点击 [换一段示例] 或直接编辑文案；3. 点击 [开始合成]；4. 点击 [播放结果] 试听，右侧查看参数与日志。命令行 --auto 自动合成首条示例。
- **`_1601_ZTTS_Kokoro_Presets`（场景卡片架 / Scene Cards）** — 【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 场景预设柜，一页看完 kokoro 适合的典型语气。点击路径：1. 左侧选择场景；2. 右侧修改文本并选音色、语速；3. 点击 [生成本地配音]；4. 点击 [播放上次结果] 回放。命令行 --auto 自动载入首个场景并生成。
- **`_1602_ZTTS_Kokoro_Batch`（章节朗读队列 / Chapter Queue）** — 【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 批量朗读队列，演示 kokoro 逐行生成独立 WAV。点击路径：1. 左侧逐行输入文案；2. 选音色与语速；3. 点击 [开始批量合成]；4. 右侧查看队列状态与日志，完成后播放或打开目录。命令行 --auto 自动跑完示例队列。
- **`_1603_ZTTS_Kokoro_Voices`（旁白选角室 / Narrator Casting）** — 【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 试音间，列出 kokoro 当前可用音色并逐条试听。点击路径：1. 左侧选择音色；2. 右侧修改试听样本；3. 点击 [试听所选音色]；4. 点击 [播放上次试听] 回放。命令行 --auto 选择默认音色完成一次试听。
- **`_1604_ZTTS_Kokoro_Diag`（引擎体检站 / Engine Health）** — 【温润绘本声线 · 把每个章节读成一场小剧场】用途：对 Kokoro Storybook 的 LingoFuse 服务做 8 项端到端体检。点击路径：1. 点击 [运行全部自检]；2. 左侧查看逐项 PASS/FAIL；3. 右侧查看服务信息；4. 可点击 [Ping 服务] 或 [复制诊断摘要]。命令行 --auto 自动完成 8 项检查并截图。
- **`_1640_ZTTS_Kokoro_Story`（故事分镜台 / Storyboard Sequencer）** — 【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 分镜配音台，把长文案按场景拆成镜头逐条生成。点击路径：1. 左侧用 [Scene] 或空行分隔场景；2. 点击 [拆分分镜]；3. 选音色与语速；4. 点击 [渲染全部分镜]，右侧查看每镜状态。命令行 --auto 自动拆分并渲染 3 个示例分镜。
- **`_1641_ZTTS_Kokoro_PhrasePad`（台词积木板 / Phrase Palette）** — 【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 台词积木板，把 kokoro 常用短句做成一键拼接的词块台。点击路径：1. 点击句子按钮把词块追加到编辑区；2. 继续手改文案；3. 选音色与语速；4. 点击 [合成当前段落] 后播放。命令行 --auto 自动拼接两块示例并完成合成。
- **`_1642_ZTTS_Kokoro_Teleprompter`（绘本提词器 / Cue Prompter）** — 【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 大字提词器，用高对比大字找到播音节奏，再交给 kokoro 配音。点击路径：1. 左侧调整提词文本并查看字数与预计时长；2. 选音色与语速；3. 点击 [提示并合成]；4. 点击 [播放结果] 跟读比对。命令行 --auto 自动载入例稿并合成。

### 运行示例

```powershell
$env:TTS_LAB_ROOT = '<data-root>'
$env:TTS_LF_PYTHON = '<Python>\python.exe'
.\demos\pascal\Binary\_1600_ZTTS_Kokoro_Studio.exe --auto --shot
.\demos\pascal\Binary\_1601_ZTTS_Kokoro_Presets.exe --auto --shot
.\demos\pascal\Binary\_1602_ZTTS_Kokoro_Batch.exe --auto --shot
.\demos\pascal\Binary\_1603_ZTTS_Kokoro_Voices.exe --auto --shot
.\demos\pascal\Binary\_1604_ZTTS_Kokoro_Diag.exe --auto --shot
.\demos\pascal\Binary\_1640_ZTTS_Kokoro_Story.exe --auto --shot
.\demos\pascal\Binary\_1641_ZTTS_Kokoro_PhrasePad.exe --auto --shot
.\demos\pascal\Binary\_1642_ZTTS_Kokoro_Teleprompter.exe --auto --shot
```

### 构建

```powershell
pmmake demos\pascal\pmmake.pms --mode=Release
# 或单个工程：
lazbuild.exe demos\pascal\_1600_ZTTS_Kokoro_Studio\_1600_ZTTS_Kokoro_Studio.lpi
```

需要 Lazarus 4.8 / FPC 3.2.2、Z 核心 Pascal 单元与 LingoFuse Pascal 绑定（见 `clients\pascal`）。
