---
title: "OpenSSL as the TLS backend"
description: "The OpenSSL TLS module lets Blazium use OpenSSL instead of mbedTLS for TLS, DTLS and the Crypto API."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: openssl-tls-module
author: Bioblaze Payne
hosts: []
---
# OpenSSL as the TLS backend

Godot uses mbedTLS for HTTPS, WebSocket over TLS, DTLS and the `Crypto` class. Blazium can use OpenSSL for the same jobs. Your scripts do not change: `StreamPeerTLS`, `PacketPeerDTLS`, `DTLSServer`, `TLSOptions`, `Crypto` and `CryptoKey` keep their API, and OpenSSL does the work underneath.

Why bother: OpenSSL is what most servers and platform SDKs already trust, it gets security fixes quickly, and some platforms require it.

## What the tests check

The test project checks that every class above exists and works on the OpenSSL backend, for example generating and reloading a key:

```gdscript
var crypto := Crypto.new()
var key := crypto.generate_rsa(2048)
key.save("user://test.key")
var loaded_key := CryptoKey.new()
loaded_key.load("user://test.key")
```

It then runs TLS and DTLS handshakes on the same backend. The recording below is the run on the released 0.9.83 editor.

## See it run

![OpenSSL TLS tests running on Blazium 0.9.83](assets/openssl-tls-tests.gif)

The [openssl_tls_module_tests](https://github.com/blazium-games/openssl_tls_module_tests) project runs 18 Autowork tests with 212 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-openssl-tls-walkthrough.mp4) shows the test code it runs.
