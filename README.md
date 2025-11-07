# icmp_test

## 使い方

### 起動


```console
$ docker compose up -d --build
```

### 停止

```console
$ docker compose down
```

#### 再起動に失敗した場合

アドレス被りなどが発生してリソースを解放したい場合

```console
$ docker system prune
```

## コンテナへの接続

```console
$ docker compose exec -it device_a /bin/bash
root@device-a:/#
```

## NWについて

Dockerでは`x.x.x.1`がホストマシンに相当する。

> [Docker のネットワークについて理解する (none, host, bridge)](https://maku77.github.io/p/7fjnqtw/)
