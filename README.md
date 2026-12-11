# 🚀 Flutter No-Cookie Crypto Ads

[🇬🇧 English](#-english) | [🇵🇹 Português](#-português)

---

## 🇬🇧 English

A clean, self-service **direct Crypto Sponsorship widget** for Flutter Web, Mobile & Desktop.

Built for developers and indie hackers who want to monetize their apps or websites **without middlemen, slow ad network approvals, or annoying GDPR cookie pop-ups**.

### 📁 Repository Structure

* **`lib/crypto_ad_slot.dart`** — **Full version** (uses `http` & `url_launcher`). Automatically fetches live public metrics from GoatCounter and opens external links/email clients natively.
* **`zero_dependencies/crypto_ad_slot.dart`** — **Zero-dependency single-file version** (uses only native Flutter/Dart SDKs). Drop it into any project with zero `pubspec.yaml` changes.

### ✨ Features
* **Zero Middlemen:** Sponsors pay directly to your crypto wallets (BTC, USDT, USDC, SOL, Lightning, or any coin you add).
* **No-Cookie Public Metrics:** Display transparent audience metrics without tracking scripts or cookies (supports live JSON fetch from [GoatCounter](https://goatcounter.com) in the full version, or custom metrics text in the zero-dependency version).
* **100% Self-Service Flow:** Clicking *"Advertise in this slot"* opens a modal displaying your audience metrics, one-click copyable wallet addresses, and a quick submission form (title, target URL, and TXID).
* **Privacy-First:** Zero tracking scripts, zero cookies, zero external ad iframes.

---

### 🛠️ Option 1: Zero-Dependency Version (`zero_dependencies/crypto_ad_slot.dart`)

No packages required! Just copy `zero_dependencies/crypto_ad_slot.dart` into your project:

```dart
import 'package:flutter/material.dart';
import 'crypto_ad_slot.dart';

CryptoAdSlot(
  language: 'en', // Supports 'en' or 'pt'
  pricingInfo: '15 USDT / week',
  contactEmail: 'ads@yourdomain.com',
  metricsText: '12.4k monthly views • 100% No Cookies',
  cryptoWallets: const {
    'USDT / USDC (Polygon / BSC)': '0xYourWalletAddressHere...',
    'Bitcoin (BTC)': 'bc1qYourBitcoinAddressHere...',
    'Solana (SOL)': 'YourSolanaAddressHere...',
  },
  // Optional: custom URL opener (if omitted, copies URL to clipboard)
  // onOpenUrl: (url) => launchUrl(Uri.parse(url)),
  //
  // Once a sponsor is active, uncomment this block:
  // activeAd: const CryptoAdData(
  //   title: 'Sponsor Project Name',
  //   subtitle: 'Short description of the product or service.',
  //   targetUrl: 'https://example.com',
  // ),
)
```

---

### 🛠️ Option 2: Full Version (`lib/crypto_ad_slot.dart`)

Add the dependencies to your `pubspec.yaml`:

```bash
flutter pub add http url_launcher
```

```dart
import 'package:flutter/material.dart';
import 'crypto_ad_slot.dart';

CryptoAdSlot(
  pricingInfo: '15 USDT / week',
  contactEmail: 'ads@yourdomain.com',
  // Optional: automatically fetches live total views from GoatCounter (no cookies)
  goatCounterJsonUrl: 'https://goatcounter.com',
  fallbackMetricsText: 'Verified organic traffic • 100% No Cookies',
  cryptoWallets: const {
    'USDT / USDC (Polygon / BSC)': '0xYourWalletAddressHere...',
    'Bitcoin (BTC)': 'bc1qYourBitcoinAddressHere...',
    'Solana (SOL)': 'YourSolanaAddressHere...',
  },
  // Once a sponsor is active, uncomment this block:
  // activeAd: const CryptoAdData(
  //   title: 'Sponsor Project Name',
  //   subtitle: 'Short description of the product or service.',
  //   targetUrl: 'https://example.com',
  // ),
)
```

#### 📊 How to enable live no-cookie metrics (No approval needed)
1. Create a free account on [GoatCounter](https://goatcounter.com) (open-source, no cookies, instant setup).
2. In your GoatCounter settings, enable **"Allow public access to counter"**.
3. Pass `https://YOUR_https://goatcounter.com` to `goatCounterJsonUrl`.

---

## 🇵🇹 Português

Um componente elegante e autónomo de **patrocínio direto via Criptomoedas** para Flutter Web, Mobile e Desktop.

Feito para programadores e criadores que querem monetizar as suas apps ou sites **sem intermediários, sem aprovações demoradas de redes de anúncios e sem pop-ups chatos de cookies (RGPD-friendly)**.

### 📁 Estrutura do Repositório

* **`lib/crypto_ad_slot.dart`** — **Versão completa** (usa `http` e `url_launcher`). Lê automaticamente métricas públicas em tempo real do GoatCounter e abre links/e-mails nativamente.
* **`zero_dependencies/crypto_ad_slot.dart`** — **Versão única sem dependências** (usa apenas o SDK nativo do Flutter/Dart). Basta colar no projeto sem alterar o `pubspec.yaml`.

### ✨ Funcionalidades
* **Zero Intermediários:** O anunciante paga diretamente na tua carteira (BTC, USDT, USDC, SOL, Lightning ou qualquer outra moeda).
* **Métricas Públicas sem Cookies:** Mostra métricas transparentes sem scripts de rastreamento nem cookies (suporta leitura automática JSON do [GoatCounter](https://goatcounter.com) na versão completa, ou texto personalizado na versão sem dependências).
* **Totalmente Self-Service:** Ao clicar em *"Anuncie neste espaço"*, abre um modal onde o anunciante vê as métricas, copia o endereço da tua carteira com um clique e preenche os dados do anúncio (título, link e TXID).
* **Focado em Privacidade:** Sem scripts de rastreamento, sem cookies e sem iframes externos pesados.

---

### 🛠️ Opção 1: Versão Zero Dependências (`zero_dependencies/crypto_ad_slot.dart`)

Não precisa de pacotes externos! Basta copiar o ficheiro `zero_dependencies/crypto_ad_slot.dart` para o teu projeto:

```dart
import 'package:flutter/material.dart';
import 'crypto_ad_slot.dart';

CryptoAdSlot(
  language: 'pt', // Suporta 'pt' ou 'en'
  pricingInfo: '15 USDT / semana',
  contactEmail: 'patrocinios@teudominio.com',
  metricsText: '12.4k visitas/mês • 100% Sem Cookies',
  cryptoWallets: const {
    'USDT / USDC (Polygon / BSC)': '0xSeuEnderecoAqui...',
    'Bitcoin (BTC)': 'bc1qSeuEnderecoAqui...',
    'Solana (SOL)': 'SeuEnderecoSolanaAqui...',
  },
  // Opcional: abrir URL personalizado (se omitido, copia o link para a área de transferência)
  // onOpenUrl: (url) => launchUrl(Uri.parse(url)),
  //
  // Quando tiveres um anunciante ativo, basta descomentar:
  // activeAd: const CryptoAdData(
  //   title: 'Nome do Patrocinador',
  //   subtitle: 'Descrição curta do projeto ou serviço.',
  //   targetUrl: 'https://exemplo.com',
  // ),
)
```

---

### 🛠️ Opção 2: Versão Completa (`lib/crypto_ad_slot.dart`)

Adiciona as dependências ao teu `pubspec.yaml`:

```bash
flutter pub add http url_launcher
```

```dart
import 'package:flutter/material.dart';
import 'crypto_ad_slot.dart';

CryptoAdSlot(
  pricingInfo: '15 USDT / semana',
  contactEmail: 'patrocinios@teudominio.com',
  // Opcional: lê automaticamente as visitas do GoatCounter (sem cookies)
  goatCounterJsonUrl: 'https://goatcounter.com',
  fallbackMetricsText: 'Tráfego orgânico verificado • 100% Sem Cookies',
  cryptoWallets: const {
    'USDT / USDC (Polygon / BSC)': '0xSeuEnderecoAqui...',
    'Bitcoin (BTC)': 'bc1qSeuEnderecoAqui...',
    'Solana (SOL)': 'SeuEnderecoSolanaAqui...',
  },
  // Quando tiveres um anunciante ativo, basta descomentar:
  // activeAd: const CryptoAdData(
  //   title: 'Nome do Patrocinador',
  //   subtitle: 'Descrição curta do projeto ou serviço.',
  //   targetUrl: 'https://exemplo.com',
  // ),
)
```

#### 📊 Como ativar métricas públicas sem aprovação
1. Cria uma conta gratuita no [GoatCounter](https://goatcounter.com) (não usa cookies nem precisa de aprovação).
2. Nas definições do teu painel GoatCounter, ativa a opção **"Allow public access to counter"**.
3. Passa o link `https://TEU_https://goatcounter.com` no parâmetro `goatCounterJsonUrl`.

---

## 📄 License / Licença
MIT — Free to use, modify, and distribute.
