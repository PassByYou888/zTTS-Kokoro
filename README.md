# zTTS-Kokoro

> **Z 系开源项目导航**：本项目属于 Z 系开源生态。项目入口 [zpascal.net/capabilities.html?cat=voice](https://zpascal.net/capabilities.html?cat=voice) · 能力与下载总览 [zpascal.net](https://zpascal.net/) · 桌面工作台 [Z-Studio](https://zpascal.net/zstudio.html) · 开源主页 [GitHub @PassByYou888](https://github.com/PassByYou888) · 问题反馈 [Issues](https://github.com/PassByYou888/zTTS-Kokoro/issues)

> 中文版：[README.md](README.md) | English version: [README_en.md](README_en.md)

> **开发理念：以人类为中心，借助 AI 的力量。** 老张的所有项目都坚持这一原则：离开 AI 之后，人类仍然可以胜任并接手现有的开发。例如，你现在使用一个仓库的代码继续开发，可以完全脱离 AI，依靠源码、文档和常规工程流程独立完成；AI 只是加速开发的力量，不是接手项目的门槛。

**独立单后端文本转语音（TTS）项目：Kokoro-82M v1.1 多语言 ONNX（sherpa-onnx，CPU）+ LingoFuse 服务 + Pascal 客户端与命令行 Demo。**

zTTS 系列把每个 TTS 后端拆成一个可独立下载、独立运行、独立发布的开源项目。本仓库是系列第 1 个：`zTTS-Kokoro`，只包含 Kokoro 一个后端，默认从独立 ModelScope 仓库 `PassByYou888/tts-lf-kokoro` 下载模型，不依赖多引擎合集。

---

## 功能概览

- 单引擎 Python 服务：`tts_lf_service.py` 通过 LingoFuse 暴露 App `TTS`（端点 `ipc:tts`），只注册 `kokoro` 一个引擎，模型加载与合成都由 `src/ttslf/workers/kokoro_sherpa.py` 完成。
- Kokoro-82M v1.1 多语言 ONNX：103 个说话人，24 kHz，支持中文、英文、日文等；CPU 推理，无需 GPU。
- 独立模型下载器：`download_models.py`（仅 Python 标准库）按 `config/models.json` 从 `PassByYou888/tts-lf-kokoro` 下载 376 个运行文件（406.8 MB），支持大小校验、SHA256 校验与断点续传占位文件。
- Pascal 客户端与命令行 Demo：`clients/pascal/` 为客户端单元，`demos/pascal/_1510_ZTTS_Kokoro_CLI/ztTTS_Kokoro_demo_cli.lpr` 复制自 `TTSPascal_Demo` 的 Pascal 命令行示例并改编为单后端 10 项自检。
- 实测验证：Windows x64 上 FPC 3.2.2 编译通过；`_1510_ZTTS_Kokoro_CLI.exe --auto` 在 GPU 环境（CUDA） 上 10/10 PASS；从空目录从 ModelScope 重新下载并校验 376/376 通过。

---

## 架构

```mermaid
flowchart LR
  A["Pascal Demo (_1510_ZTTS_Kokoro_CLI.exe)"] -->|"LingoFuse ipc:tts (App TTS)"| B["tts_lf_service.py (Python 控制进程)"]
  B --> C["worker: kokoro_sherpa.py (独立 venv + sherpa-onnx, CPU)"]
  C --> D["Kokoro-82M v1.1 ONNX 模型 (data/models/kokoro/kokoro-multi-lang-v1_1)"]
  D --> E["WAV 输出 (out/pascal_kokoro_demo.wav)"]
```

---

## 目录结构

- `tts_lf_service.py`：服务入口（`--info`、`--engines`、`--selftest --engine kokoro`、常驻服务）。
- `src/ttslf/`：服务配置、引擎管理、LingoFuse 传输、协议与唯一 worker `workers/kokoro_sherpa.py`。
- `config/models.json`：唯一模型 `kokoro` 的清单（376 个运行文件 + 大小 + SHA256，来源 `PassByYou888/tts-lf-kokoro`）。
- `config/service.json`：唯一引擎 `kokoro` 的服务配置。
- `download_models.py`、`scripts/download_models.py`：模型下载与校验。
- `vendor/lingofuse/`：LingoFuse Python 绑定（MIT，供服务进程调用原生 DLL）。
- `clients/pascal/`：Pascal 客户端单元（`TTS.Client.pas`、`TTS.Service.Manager.pas` 等 7 个单元与 LingoFuse 绑定）。
- `demos/pascal/_1510_ZTTS_Kokoro_CLI/`：复制自 `TTSPascal_Demo` 并改编的 Pascal 命令行 Demo 源码。
- `demos/pascal/Binary/`：编译产物与运行证据（exe、dll 由 `.gitignore` 忽略，结果 JSON/日志/WAV 存入 `source-data/demo/`）。
- `source-data/`：真实运行的证据（Pascal Demo 结果、下载日志）。
- `docs/`：使用说明与接口文档。
- `LICENSES/`、`THIRD_PARTY_NOTICES.md`、`LICENSE`：许可证与第三方声明。

---

## 快速开始（Windows x64）

### 1. 准备数据根目录

服务端用 `TTS_LAB_ROOT` 指定数据根目录（模型、engine venv、输出目录都在它下面）。不设置时默认是 `<仓库>\data`。下面以仓库内 `data` 为例：

```powershell
cd <仓库目录>
$env:TTS_LAB_ROOT = (Join-Path (Get-Location) 'data')
```

### 2. 下载并校验模型（默认独立 ModelScope 仓库）

```powershell
python scripts\download_models.py --hash
python scripts\download_models.py --check --hash
```

预期：`模型完整 1 / 1，缺失文件 0，异常文件 0`，模型落在 `%TTS_LAB_ROOT%\models\kokoro\kokoro-multi-lang-v1_1`。如果已有模型，可直接把 `TTS_LAB_ROOT` 指向已有数据根（例如作者机器 `<tts-workspace>`）后 `--check --hash`。

### 3. 准备 worker 的 Python 3.11 环境

```powershell
python -m venv "%TTS_LAB_ROOT%\envs\sherpa"
& "%TTS_LAB_ROOT%\envs\sherpa\Scripts\python.exe" -m pip install -r requirements\engine-kokoro-py311.txt
```

`config\service.json` 里该引擎的 `python` 默认指向 `${TTS_LAB_ROOT}\envs\sherpa\Scripts\python.exe`，也可自行修改。

### 4. 运行服务自检

控制进程只需要 Python 标准库（实测 Python 3.14.7）：

```powershell
python -X utf8 tts_lf_service.py --engines
python -X utf8 tts_lf_service.py --selftest --engine kokoro --text "你好，世界，这是 zTTS-Kokoro 自检。"
```

### 5. 准备 LingoFuse 原生 DLL 并编译 Pascal Demo

Pascal 端需要 4 个 LingoFuse 原生 DLL（`LingoFuse64.dll`、`z_ipc_64.dll`、`mimalloc64.dll`、`mimalloc-redirect.dll`），不随 Git 仓库分发：

```powershell
powershell -ExecutionPolicy Bypass -File scripts\fetch_runtime.ps1 -Source <lingofuse-root>\Binary
powershell -ExecutionPolicy Bypass -File scripts\build_pascal_demo.ps1
```

> Pascal Make：工程文件由 `demos\pascal\pmmake.pms` 生成/矫正，也可用 `pmmake demos\pascal\pmmake.pms --build --mode=Release` 驱动构建（Z 核心单元需在 FPC 全局路径中）。

编译需要 Lazarus 4.8 / FPC 3.2.2（`<Lazarus>\fpc\3.2.2\bin\x86_64-win64\fpc.exe`）、Z 系核心库 Pascal 单元（`<core-lib>` 或 `<workspace>\rootlink`）以及 LingoFuse Pascal 绑定（`<lingofuse-root>\pascal` 或 `<workspace>\rootlink\LingoFuse\pascal`）。

### 6. 运行 Pascal Demo

```powershell
$env:TTS_LF_PYTHON = '<Python>\python.exe'   # 可选：控制进程 Python，默认会尝试 <Python>\python.exe 等
.\demos\pascal\Binary\_1510_ZTTS_Kokoro_CLI.exe --auto
.\demos\pascal\Binary\_1510_ZTTS_Kokoro_CLI.exe --synth --engine=kokoro --text="你好，世界"
```

`--auto` 自动拉起单引擎服务、执行 10 项检查并停止服务，结果写入 `demos\pascal\Binary\_1510_ZTTS_Kokoro_CLI_result.json` 与 `_run.log`。本次交付实测输出：`RESULT: 10/10 PASS`（exit 0）。

---

## 实测记录（2026-12-22，GPU 环境（CUDA），Windows x64 + GPU 环境（CUDA） 环境，CPU 跑 Kokoro）

- Pascal Demo 10/10 PASS：`service_ready`、`client_connect`、`info`、`list_engines`、`list_voices_kokoro`、`synth_kokoro`、`error_unknown_engine`、`error_empty_text`、`workers_ready`、`service_stopped`。
- Kokoro 合成：默认中文语音 `voice=3`，示例文本合成 5.709 秒 WAV（24 kHz，274,078 字节），合成耗时 1.703 秒，RTF 0.298。
- 模型下载：从 `PassByYou888/tts-lf-kokoro` 在全新空目录下载 376/376 文件（406.8 MB）并 SHA256 全通过。
- 证据文件：`source-data/demo/_1510_ZTTS_Kokoro_CLI_result.json`、`source-data/demo/_1510_ZTTS_Kokoro_CLI_run.log`、`source-data/demo/pascal_kokoro_demo.wav`、`source-data/download_test.log`。

---

## 模型与上游

- 模型：Kokoro-82M v1.1 多语言 ONNX（sherpa-onnx 发行包 `kokoro-multi-lang-v1_1.tar.bz2`）；上游代码 https://github.com/hexgrad/kokoro 与 https://github.com/k2-fsa/sherpa-onnx ；许可 Apache-2.0（espeak-ng 数据为 GPL-3.0，随包分发，见 `THIRD_PARTY_NOTICES.md`）。
- 独立 ModelScope 仓库：https://www.modelscope.cn/models/PassByYou888/tts-lf-kokoro （本仓库默认下载源；仅作收集与国内镜像，不主张对第三方模型权重的新增版权）。
- 本仓库由 TTS-LF 的单后端运行部件拆分而来（TTS-LF 版本 0.1.0），仅保留 Kokoro 所需服务、worker、模型清单与配置；Pascal Demo 源码复制自作者的 `TTSPascal_Demo` 并按单后端改写。

---

## Lazarus GUI 演示（8 个 · 差异化主题）

除命令行 Demo 外，本仓库提供 8 个 Lazarus + FPC（LCL）原生 Windows GUI Demo，统一主题为 **Kokoro Storybook**，全部走同一个 LingoFuse `ipc:tts` 端点：

- `_1600_ZTTS_Kokoro_Studio`（绘本朗读创作台 / Story Voice Desk）：【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 主创作台，围绕 kokoro 单引擎完成一次可回放的语音合成。点击路径：1. 选音色并调节语速；2. 点击 [换一段示例] 或直接编辑文案；3. 点击 [开始合成]；4. 点击 [播放结果] 试听，右侧查看参数与日志。命令行 --auto 自动合成首条示例。
- `_1601_ZTTS_Kokoro_Presets`（场景卡片架 / Scene Cards）：【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 场景预设柜，一页看完 kokoro 适合的典型语气。点击路径：1. 左侧选择场景；2. 右侧修改文本并选音色、语速；3. 点击 [生成本地配音]；4. 点击 [播放上次结果] 回放。命令行 --auto 自动载入首个场景并生成。
- `_1602_ZTTS_Kokoro_Batch`（章节朗读队列 / Chapter Queue）：【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 批量朗读队列，演示 kokoro 逐行生成独立 WAV。点击路径：1. 左侧逐行输入文案；2. 选音色与语速；3. 点击 [开始批量合成]；4. 右侧查看队列状态与日志，完成后播放或打开目录。命令行 --auto 自动跑完示例队列。
- `_1603_ZTTS_Kokoro_Voices`（旁白选角室 / Narrator Casting）：【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 试音间，列出 kokoro 当前可用音色并逐条试听。点击路径：1. 左侧选择音色；2. 右侧修改试听样本；3. 点击 [试听所选音色]；4. 点击 [播放上次试听] 回放。命令行 --auto 选择默认音色完成一次试听。
- `_1604_ZTTS_Kokoro_Diag`（引擎体检站 / Engine Health）：【温润绘本声线 · 把每个章节读成一场小剧场】用途：对 Kokoro Storybook 的 LingoFuse 服务做 8 项端到端体检。点击路径：1. 点击 [运行全部自检]；2. 左侧查看逐项 PASS/FAIL；3. 右侧查看服务信息；4. 可点击 [Ping 服务] 或 [复制诊断摘要]。命令行 --auto 自动完成 8 项检查并截图。
- `_1640_ZTTS_Kokoro_Story`（故事分镜台 / Storyboard Sequencer）：【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 分镜配音台，把长文案按场景拆成镜头逐条生成。点击路径：1. 左侧用 [Scene] 或空行分隔场景；2. 点击 [拆分分镜]；3. 选音色与语速；4. 点击 [渲染全部分镜]，右侧查看每镜状态。命令行 --auto 自动拆分并渲染 3 个示例分镜。
- `_1641_ZTTS_Kokoro_PhrasePad`（台词积木板 / Phrase Palette）：【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 台词积木板，把 kokoro 常用短句做成一键拼接的词块台。点击路径：1. 点击句子按钮把词块追加到编辑区；2. 继续手改文案；3. 选音色与语速；4. 点击 [合成当前段落] 后播放。命令行 --auto 自动拼接两块示例并完成合成。
- `_1642_ZTTS_Kokoro_Teleprompter`（绘本提词器 / Cue Prompter）：【温润绘本声线 · 把每个章节读成一场小剧场】用途：Kokoro Storybook 大字提词器，用高对比大字找到播音节奏，再交给 kokoro 配音。点击路径：1. 左侧调整提词文本并查看字数与预计时长；2. 选音色与语速；3. 点击 [提示并合成]；4. 点击 [播放结果] 跟读比对。命令行 --auto 自动载入例稿并合成。

全部窗体均为完整 `.lfm` 设计文件 + `.pas` 事件/业务代码成对实现（不在代码中批量创建标准控件），正文 >= 12pt，界面顶部写明用途与点击路径；支持 `--auto` 自动运行、`--shot` 自动截图。点击路径、运行与构建命令见 `demos/pascal/README.md`，编号台账见 `demos/pascal/LEDGER.md`。

## 已知范围

- 仅 Windows x64 上实测；Linux/macOS/ARM 未验证。
- 仅 Kokoro（sherpa-onnx CPU）一个后端；不包含其它 TTS 引擎。
- 命令行 Demo 之外还提供 8 个 Lazarus + FPC（LCL）原生 GUI Demo（5 个基础工作台 + 3 个本仓展示角色），带真实窗口截图；详见 `demos/pascal/README.md`。
- 本项目不随 Git 分发模型权重和 LingoFuse 原生 DLL。

---

## 许可证

- 本仓库自有代码与文档：Apache-2.0，见 `LICENSE`。
- 第三方源码、模型权重与依赖许可：见 `THIRD_PARTY_NOTICES.md` 与 `LICENSES/`。

---

## 项目依赖关系

- 本仓库为独立项目，未声明对其他同系列仓库的强制依赖；构建与运行所需的工具链、第三方组件与模型等条件见上文对应章节。

---

## 技术体系构成

按项目源码文件归类：

- 音频编解码与语音体系（S16）
- 跨语言 RPC 与分布式体系（S07）
- AI 体系（S17）

---

## 代码量统计

- 代码行（非空、非注释）：23,723 行
- 物理行：31,049 行
- 代码文件：66 个
- 语言构成：Python 18,384 行（77.5%）；Pascal 5,182 行（21.8%）；Shell/Bat/PS 157 行（0.7%）
- 统计口径：代码行为非空且非注释行，不统计二进制、窗体与工程描述文件。

---

## AI 重生成成本假设估算

> 说明：本仓库代码不一定是全部由 AI 生成，很多可能由人工编写；以下仅为“如果本项目全部代码由 AI 从零重新生成”的假设性估算，不代表实际发生费用。价格按 2026 年 12 月 API 标价（1 美元 ≈ 7.1 元人民币）；假设白天工作（不使用 DeepSeek 夜间空闲折扣），按统计学估算，平均每个项目会失败 3 次以上；这里按 3 次失败保守计算（1 次成功 + 3 次失败重试，共 4 次尝试），每轮尝试按源码 token 的输入 5 倍、输出 2 倍计算，不含缓存与 Batch 折扣。
>
> 所有项目都不是凭空造出来的，而是在反反复复的失败、跌倒与重试中不断尝试做出来的，这也是 AI 智能体开发项目的常态。在智能体与 AI 时代普及之前，作者经常推翻自己的设计与架构；每一次推翻都是一次进步，每一次推翻也都是从头再来。大家可以从 ZServer4D，以及从 ZNet 到 ZNetV2 等项目的演进中看到这种蛛丝马迹。

- 源码规模：约 353,660 tokens（按 3.34 字符/token 抽样换算）
- 假设 token 消耗：输入约 7,073,200 tokens、输出约 2,829,280 tokens
- DeepSeek（deepseek-v4-pro 白天价）：约 ¥140（$19.73）
- Claude（Claude Sonnet 5.5/5.6）：约 ¥301（$42.44）
- GPT（GPT-6.2 Sol）：约 ¥301（$42.44）

---

## 授权与法律风险自评清单

> 本清单为工程自评，不构成法律意见，也不构成权利无瑕疵担保；使用或分发前请阅读根 `LICENSE`、`THIRD_PARTY_NOTICES.md` 与 `LICENSES/`。

- **根许可**：Apache-2.0（见根目录 `LICENSE`）；第三方组件保留其原许可。
- **源码再分发**：保留根 `LICENSE`、版权声明、源文件头归属与第三方许可提示；修改第三方文件须保留原声明并注明修改。
- **二进制与模型分发**：随包附带本仓库的许可与第三方声明；若 Release 附件包含第三方库/模型，按上游要求附带其许可全文与归属。
- **商业/闭源分发**：核对根许可与全部第三方许可的署名、源代码提供、专利及再分发义务。
- **专利与标准**：如涉及编解码、算法、模型或行业标准，仓库许可不授予专利许可，商业分发前自行做 FTO/专利评估。
- **无担保**：软件按“现状”提供，不附带适销性、特定用途适用性或不侵权担保，使用风险自担。
- **结论**：如不能接受上述任一残余风险，请先替换相关组件、取得授权或停止使用/分发。

## 关于作者

**老张（QQ: 600585）** — 独立开发者（PassByYou888），长期维护 Z 系开源项目。项目与反馈：<https://github.com/PassByYou888>。

<!-- ZMODELS:START -->
## 可用大模型（ModelScope PassByYou888）

本项目的本地大模型由 [PassByYou888](https://www.modelscope.cn/organization/PassByYou888) 托管在 ModelScope，共 4 个适用模型；每个模型在本项目中的作用、原始发源地（上游）、许可与下载命令见 [MODELS.md](MODELS.md)，网站存档见 [zpascal.net/models.html](https://zpascal.net/models.html)。

适用模型：`moss-tts-nano-100m`、`vibevoice-1.5b`、`moss-ttsd-v0.5`、`step-audio-tts-3b`
<!-- ZMODELS:END -->
