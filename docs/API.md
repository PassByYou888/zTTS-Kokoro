# zTTS-Kokoro API 参考

服务在 LingoFuse 上的身份固定为：App 名 `TTS`，默认端点 `ipc:tts`，协议版本 1。所有 API 都使用 LingoFuse Call，请求/响应为 JSON 对象；Pascal 端对应 `clients/pascal/TTS.Client.pas` 与 `TTS.Protocol.pas`。

## 通用信封

- 成功：`{"ok":true,"data":{...}}`
- 失败：`{"ok":false,"error":{"code":"...","message":"..."}}`
- 常见错误码：`UNKNOWN_ENGINE`、`TEXT_EMPTY`、`BAD_REQUEST`、`ENGINE_DISABLED`、`WORKER_FAILED`。

## tts.info

- 请求：`data:{}`
- 返回：`service`（`zTTS-Kokoro`）、`version`、`protocol`、`app`（`TTS`）、`default_engine`（`kokoro`）、`engines_total`（1）、`engines_ready`、`uptime_s`、`synth_count`、`fail_count`、`out_dir`、`python`。

## tts.health

- 请求：`data:{}`
- 返回：`tts.info` 的全部字段，并附加 `engines` 明细。

## tts.list_engines

- 请求：`data:{}`
- 返回：`{"default":"kokoro","engines":[{"id":"kokoro","title":"...","upstream":"...","license":"Apache-2.0","languages":["zh","en","ja"],"device":"cpu","enabled":true,"python_ok":true,"model_ok":true,"running":false,"status":"stopped|ready|...","default_voice":"3","voice_count":3,"notes":"..."}]}`。

## tts.list_voices

- 请求：`data:{"engine":"kokoro"}`，`engine` 省略时使用默认引擎。
- 返回：`{"engine":"kokoro","default":"3","count":3,"voices":[{"id":"3","name":"中文默认音色 #3"},...]}`。
- Kokoro 的 voices 来自 `config/service.json` 的三个代表音色；完整 103 个说话人可用数字 id 0..102 直接传入 `voice`。

## tts.synthesize

- 请求：`data:{"text":"你好，世界","engine":"kokoro","voice":"3","speed":1.0,"out":"可选的 WAV 绝对路径"}`
- `text` 不能为空；`engine` 省略时使用 `kokoro`；`voice` 可为空、配置中的名字或数字说话人 id；`speed` 默认 1.0；`out` 省略时自动保存到服务 `out_dir`。
- 返回：`{"ok":true,"engine":"kokoro","voice":"3","audio_path":"...wav","sample_rate":24000,"duration_s":3.277,"channels":1,"synth_s":0.948,"rtf":0.289,"speaker_id":3,"file_bytes":157348,"text_chars":28,"wall_ms":6775.6}`。
- 音频格式：单声道 16-bit PCM WAV，24 kHz（Kokoro 模型原生采样率）。

## tts.ping / tts.bye / tts.shutdown

- `tts.ping`：存活检查。
- `tts.bye`：调用方离开登记，不关闭服务。
- `tts.shutdown`：请求服务进程退出（Pascal Demo 的 `--auto` 在结束时调用）。

## LingoFuse 报文示例

```json
{"v":1,"seq":7,"data":{"text":"你好，世界","engine":"kokoro","voice":"3","speed":1.0}}
```

```json
{"ok":true,"data":{"audio_path":"<tts-workspace>\out\pascal_kokoro_demo.wav","engine":"kokoro","voice":"3","sample_rate":24000,"duration_s":5.709,"channels":1,"synth_s":1.703,"rtf":0.298,"speaker_id":3,"file_bytes":274078,"text_chars":35,"wall_ms":6935.8}}
```

## 引擎配置（config/service.json）

- 唯一引擎 `kokoro`：`enabled=true`，`adapter=kokoro_sherpa`，`provider=cpu`，`num_threads=8`，`device=cpu`，`languages=["zh","en","ja"]`，`default_voice="3"`。
- 运行路径：`python=${TTS_LAB_ROOT}/envs/sherpa/Scripts/python.exe`，`model_dir=${TTS_LAB_ROOT}/models/kokoro/kokoro-multi-lang-v1_1`。
- 必填文件：`model.onnx`、`voices.bin`、`tokens.txt`。
