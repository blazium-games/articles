---
title: "Local AI in Blazium: llama.cpp and sherpa-onnx"
description: "Two modules for running AI on the player's machine: llama.cpp for language models and embeddings, sherpa-onnx for speech recognition, text to speech and voice detection."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: local-ai-llama-cpp-and-sherpa-onnx
author: Bioblaze Payne
hosts: []
---
# Local AI in Blazium: llama.cpp and sherpa-onnx

Two modules let a Blazium game run AI on the player's own machine, with no server and no API key: `llama_cpp` for text and `sherpa_onnx` for speech. Both ship in Blazium 0.9.x, the Godot 4.8 line, and both load their native runtime next to the executable, so a game that does not use them does not carry them.

## Text: llama.cpp

`LlamaCppModel` loads a GGUF model file. `LlamaCppSession` is a node that generates text from it, blocking or async, and also keeps a chat history with `chat()` and `chat_async()`. `LlamaCppEmbeddings` turns text into vectors for search and similarity.

```gdscript
var model := LlamaCppModel.new()
model.load_from_file("res://models/small.gguf")
var session := LlamaCppSession.new()
session.attach_model(model)
add_child(session)

var out: String = session.generate("Once upon a time")
var req_id: int = session.generate_async("The sky is")  # result arrives by signal

var emb := LlamaCppEmbeddings.new()
var vec: PackedFloat32Array = emb.embed("hello world")
```

The `LlamaCpp` singleton checks the runtime folder and GGUF files before you load anything, and an export plugin copies the runtime into your build.

## Speech: sherpa-onnx

`SherpaOnnxASR` turns audio into text with Whisper, transducer, SenseVoice or streaming models. `SherpaOnnxTTS` speaks. `SherpaOnnxVAD` tells you when someone is talking, using Silero VAD.

```gdscript
var asr := SherpaOnnxASR.new()
asr.load_offline_whisper("encoder.onnx", "decoder.onnx", "tokens.txt")
asr.accept_waveform(samples, 16000)

var vad := SherpaOnnxVAD.new()
vad.load_silero_vad("silero_vad.onnx")
vad.accept_waveform(chunk)
if vad.is_speech_detected():
	pass
```

Together with the [AI Context](ai-context-module) module, these cover a talking character that listens, thinks and answers without leaving the device. The method names above come from the modules' test projects; model files are yours to choose and ship.

## See it run

![llama.cpp tests running on Blazium 0.9.83](assets/llama-cpp-tests.gif)

The [llama_cpp_module_tests](https://github.com/blazium-games/llama_cpp_module_tests) project runs 27 Autowork tests with 285 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-llama-cpp-walkthrough.mp4) shows the test code it runs.

![Sherpa-ONNX speech tests running on Blazium 0.9.83](assets/sherpa-onnx-tests.gif)

The [sherpa_onnx_module_tests](https://github.com/blazium-games/sherpa_onnx_module_tests) project runs 23 Autowork tests with 306 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-sherpa-onnx-walkthrough.mp4) shows the test code it runs.
