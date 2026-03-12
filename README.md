# Darkweb — Tor Hidden Service with Docker

## Arxitektura

```
Tor Network
    │
    ▼
┌──────────────────────────────────┐
│  Docker Network (tornet)         │
│                                  │
│  ┌───────────┐    ┌───────────┐  │
│  │    tor     │───▶│   caddy   │  │
│  │ container  │    │ container │  │
│  │           │    │  :80      │  │
│  └───────────┘    └───────────┘  │
│       │                │         │
│       ▼                ▼         │
│  ./config/         ./site/       │
│  (onion keys)    (html, css)     │
└──────────────────────────────────┘
```

### Komponentlar

| Servis | Vazifasi |
|--------|----------|
| **caddy** | Statik fayllarni serve qiladi (port 80, faqat ichki network) |
| **tor** | Tor hidden service yaratadi va tashqi trafikni caddy'ga yo'naltiradi |

### Muhim papkalar

| Papka | Vazifasi |
|-------|----------|
| `site/` | HTML, CSS, JS fayllar — sayt kontenti |
| `config/` | Tor kalitlari va `.onion` hostname (persistent) |

## Ishga tushirish ketma-ketligi

### 1. Saytni tayyorlash

`site/` papkaga o'z HTML/CSS fayllaringizni joylashtiring.

### 2. Docker Compose ishga tushirish

```bash
cd /root/darkweb
docker compose up -d --build
```

### 3. Onion URL ni ko'rish

```bash
docker compose logs tor
```

Logda quyidagicha chiqadi:

```
============================================
  ONION URL: xxxxxxxxxxxxxxxx.onion
============================================
```

### 4. Saytni tekshirish

Tor Browser orqali logdagi `.onion` manzilga kiring.

### 5. To'xtatish

```bash
docker compose down
```

## Onion manzil o'zgarmasligi

`config/` papkasi bind mount sifatida tor konteynerga ulanadi.
Tor birinchi ishga tushganda bu papkaga `hostname` va `hs_ed25519_secret_key` fayllarini yaratadi.
`docker compose down` va qayta `up` qilsangiz ham kalitlar saqlanib qoladi — **.onion manzil o'zgarmaydi**.

> **Ogohlantirish:** `config/` papkani o'chirmasang, manzil doimiy qoladi.
> Agar yangi manzil kerak bo'lsa — `config/` ichidagi fayllarni o'chiring.
