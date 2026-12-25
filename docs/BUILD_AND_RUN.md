# 构建与运行（zTTS-Kokoro）

> **Z 系核心库已内嵌**：完整的 Z 系核心库 Pascal 源码副本随仓库放在 `demos\pascal\zcore`；`-ZCoreDir` / `Z_CORE_DIR` 默认即指向该目录，无需再提供外部 Z 系路径。


## 已验证环境（L1 运行级）

- 操作系统：Windows x64（Windows 11，GPU 环境（CUDA），2026-12-22）。
- 服务控制进程：Python 3.14.7（仅标准库 + 仓库 `vendor/lingofuse`）。
- Kokoro worker：Python 3.11 虚拟环境，`sherpa-onnx==2.0.4`、`numpy==2.4.6`、`soundfile==0.14.0`（完整 19 项见 `requirements/engine-kokoro-py311.txt`）。
- Pascal 客户端与 Demo：Lazarus 4.8 / FPC 3.2.2 `x86_64-win64/fpc.exe`。
- 未验证：Linux、macOS、ARM、Delphi 运行期（本仓库未宣称 Delphi 支持）；仅 Kokoro 一个后端。

## 第一次准备

1. 选择数据根目录：设置 `TTS_LAB_ROOT`；不设置则使用 `<仓库>\data`。模型放在 `%TTS_LAB_ROOT%\models\kokoro\kokoro-multi-lang-v1_1`，worker 虚拟环境放在 `%TTS_LAB_ROOT%\envs\sherpa`。
2. 下载并校验模型：

```powershell
python scripts\download_models.py --hash
python scripts\download_models.py --check --hash
```

3. 建 worker 环境：

```powershell
python -m venv "%TTS_LAB_ROOT%\envs\sherpa"
& "%TTS_LAB_ROOT%\envs\sherpa\Scripts\python.exe" -m pip install -r requirements\engine-kokoro-py311.txt
```

4. 准备 LingoFuse 原生 DLL：运行 `scripts\fetch_runtime.ps1 -Source <含 4 个 DLL 的目录>`，脚本会把 `LingoFuse64.dll`、`z_ipc_64.dll`、`mimalloc64.dll`、`mimalloc-redirect.dll` 复制到 `deploy\`；编译好的 Demo 运行时需要这 4 个 DLL 放在 exe 同级目录（`demos\pascal\Binary\`）。

## 服务端自检

```powershell
python -X utf8 tts_lf_service.py --engines
python -X utf8 tts_lf_service.py --selftest --engine kokoro --text "你好，这是 zTTS-Kokoro 的自检。"
```

- `--engines` 应只显示 1 个引擎：`kokoro`，且 `python_ok=true`、`model_ok=true`。
- `--selftest` 返回 JSON 中应有 `"ok": true` 和 `audio_path`。

## 编译 Pascal Demo（FPC 3.2.2）

```powershell
powershell -ExecutionPolicy Bypass -File scripts\build_pascal_demo.ps1
```

> Pascal Make：工程文件由 `demos\pascal\pmmake.pms` 生成/矫正，也可用 `pmmake demos\pascal\pmmake.pms --build --mode=Release` 驱动构建（Z 核心单元需在 FPC 全局路径中）。

或手动执行：

```powershell
& '<Lazarus>\fpc\3.2.2\bin\x86_64-win64\fpc.exe' -Mdelphi `
  -Fu"<仓库>\clients\pascal" `
  -Fu'<core-lib>' `
  -Fu'<lingofuse-root>\pascal' `
  -FU"<仓库>\Temp\dcu" `
  -o"<仓库>\demos\pascal\Binary\_1510_ZTTS_Kokoro_CLI.exe" `
  "<仓库>\demos\pascal\_1510_ZTTS_Kokoro_CLI\ztTTS_Kokoro_demo_cli.lpr"
```

- 若 Z 系核心 Pascal 单元不在 `<core-lib>`，可改成 `<workspace>\rootlink` 与 `<workspace>\rootlink\LingoFuse\pascal` 等实际挂载路径。
- 编译输出 exe 的 `Binary\` 目录需存在 4 个 LingoFuse 原生 DLL。

## 运行 Pascal Demo

```powershell
$env:TTS_LF_PYTHON = '<Python>\python.exe'
.\demos\pascal\Binary\_1510_ZTTS_Kokoro_CLI.exe --auto
.\demos\pascal\Binary\_1510_ZTTS_Kokoro_CLI.exe --synth --engine=kokoro --text="你好，世界"
```

- `--auto`：拉起服务、执行 10 项检查、停止服务；10/10 PASS 时退出码 0。
- 结果写入 exe 同级的 `_1510_ZTTS_Kokoro_CLI_result.json` 与 `_1510_ZTTS_Kokoro_CLI_run.log`，WAV 默认在服务 `out_dir\pascal_kokoro_demo.wav`。
- Demo 通过向上查找父目录或 `TTS_LF_ROOT` 找到仓库根目录的 `tts_lf_service.py`；`TTS_LF_PYTHON` 指定控制进程 Python，未设置时尝试 `<Python>\python.exe` 等候选。

## 服务启动脚本

```powershell
powershell -ExecutionPolicy Bypass -File scripts\start_service.ps1 -Foreground
```

常驻服务会注册 LingoFuse App `TTS` 与端点 `ipc:tts`，直到收到 `tts.shutdown` 或进程结束。

## 本次交付的实测输出（节选）

- `source-data/demo/_1510_ZTTS_Kokoro_CLI_result.json`：`"passed":10,"total":10,"ok":true`；合成音频 5.709 秒、24 kHz、274,078 字节、`synth_s=1.703`、`rtf=0.298`。
- `source-data/download_test.log`：从 `PassByYou888/tts-lf-kokoro` 全新下载 376/376 文件并 SHA256 校验通过（`check exit=0`）。
