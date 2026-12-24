# Demo Ledger（zTTS-Kokoro）

- `_1510_ZTTS_Kokoro_CLI`：命令行自检 Demo，源文件 `_1510_ZTTS_Kokoro_CLI\ztTTS_Kokoro_demo_cli.lpr`，复制自 `TTSPascal_Demo\_1500_TTS_CLI\tts_demo_cli.lpr`，改编为单后端 10 项自检；输出 `Binary\_1510_ZTTS_Kokoro_CLI.exe`（构建产物，不入 Git），结果与日志见 `source-data\demo\`。
- 编号说明：1500 为 TTS-LF 多引擎 CLI，1501 预留 GUI；1510 起分配给 zTTS 系列单后端项目，zTTS-Kokoro 占用 1510。

## Lazarus GUI Demo（LCL，1600 段编号）

- `_1600_ZTTS_Kokoro_Studio`：单句语音工作台。用途：在线单句语音合成工作台：输入文本、选择音色、拖动语速，点击合成并试听、播放、打开输出目录。 点击路径：输入文本（或保留示例）→ 选音色、调语速 → [合成并试听] → [播放] 试听 / [打开目录]。自动模式：--auto 自动按同样流程合成示例文本并写出结果、日志和截图。源码 `demos\pascal\_1600_ZTTS_Kokoro_Studio\`（`.lfm` + `.pas` + `.lpi` + `.lpr`），exe `Binary\_1600_ZTTS_Kokoro_Studio.exe`；运行证据 `Binary\_1600_ZTTS_Kokoro_Studio_result.json`、`_run.log` 与工程目录 `_screen.png`。
- `_1601_ZTTS_Kokoro_Presets`：场景预设配音台。用途：6 个内置配音场景（产品发布、科技快讯、睡前故事、短视频开场、客服问候、教学片段），切换场景自动填充可编辑文案，一键生成。 点击路径：左侧选场景 → 选音色、调语速 → 可改右侧文案 → [生成本地配音] → [播放上次结果] / [打开输出目录]。自动模式：--auto 自动选择首个预设并生成。源码 `demos\pascal\_1601_ZTTS_Kokoro_Presets\`（`.lfm` + `.pas` + `.lpi` + `.lpr`），exe `Binary\_1601_ZTTS_Kokoro_Presets.exe`；运行证据 `Binary\_1601_ZTTS_Kokoro_Presets_result.json`、`_run.log` 与工程目录 `_screen.png`。
- `_1602_ZTTS_Kokoro_Batch`：批量朗读台。用途：多行批量合成：每行文本生成一个独立 WAV，右侧实时显示任务队列与日志。 点击路径：左侧每行输入一条文案 → 选音色、调语速 → [开始批量合成] → 查看右侧队列/日志 → [播放最后一条] / [打开输出目录]。自动模式：--auto 自动跑内置示例队列。源码 `demos\pascal\_1602_ZTTS_Kokoro_Batch\`（`.lfm` + `.pas` + `.lpi` + `.lpr`），exe `Binary\_1602_ZTTS_Kokoro_Batch.exe`；运行证据 `Binary\_1602_ZTTS_Kokoro_Batch_result.json`、`_run.log` 与工程目录 `_screen.png`。
- `_1603_ZTTS_Kokoro_Voices`：音色试听室。用途：列出引擎全部可用音色（标记默认音色），逐个试听并显示音色/服务详情。 点击路径：左侧选择音色 → 右侧修改试听样本文本 → [试听所选音色] → [播放上次试听] / [打开输出目录]。自动模式：--auto 自动选择默认音色试听一次。源码 `demos\pascal\_1603_ZTTS_Kokoro_Voices\`（`.lfm` + `.pas` + `.lpi` + `.lpr`），exe `Binary\_1603_ZTTS_Kokoro_Voices.exe`；运行证据 `Binary\_1603_ZTTS_Kokoro_Voices_result.json`、`_run.log` 与工程目录 `_screen.png`。
- `_1604_ZTTS_Kokoro_Diag`：服务诊断台。用途：对仓库 LingoFuse 服务做 8 项端到端自检（service_ready、client_connect、ping、tts_info、engine_present、list_voices、synth_roundtrip、engine_ready）。 点击路径：[运行全部自检] → 查看左侧逐项 PASS/FAIL → 右侧查看服务信息 → 可点 [Ping 服务] 单独探测。自动模式：--auto 自动执行 8 项检查并输出结果、日志和截图。源码 `demos\pascal\_1604_ZTTS_Kokoro_Diag\`（`.lfm` + `.pas` + `.lpi` + `.lpr`），exe `Binary\_1604_ZTTS_Kokoro_Diag.exe`；运行证据 `Binary\_1604_ZTTS_Kokoro_Diag_result.json`、`_run.log` 与工程目录 `_screen.png`。
