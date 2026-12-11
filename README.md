# 🚀 Flutter No-Cookie Crypto Ads

[🇬🇧 English](#-english) | [🇵🇹 Português](#-português)

---

## 🇬🇧 English

A clean, self-service **direct Crypto Sponsorship widget** for Flutter Web & Mobile.

Built for developers and indie hackers who want to monetize their apps or websites **without middlemen, slow ad network approvals, or annoying GDPR cookie pop-ups**.

### ✨ Features
* **Zero Middlemen:** Sponsors pay directly to your crypto wallets (BTC, USDT, USDC, SOL, Lightning, or any coin you add).
* **Live No-Cookie Public Metrics:** Optional built-in integration with [GoatCounter](https://goatcounter.com) public JSON endpoint (open-source & privacy-first) to prove your traffic transparently without cookies.
* **100% Self-Service Flow:** Clicking *"Advertise here"* opens a clean modal displaying your audience metrics, one-click copyable wallet addresses, and a quick submission form (title, target URL, and TXID).
* **Privacy-First:** Zero tracking scripts, zero cookies, zero external ad iframes.

### 📦 Installation
Add the dependencies to your `pubspec.yaml`:

```yaml
dependencies:
  http: ^1.2.0
  url_launcher: ^6.2.0
```

Or run via terminal:
```bash
flutter pub add http url_launcher
```

### 🛠️ Usage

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

### 📊 How to enable live no-cookie metrics (No approval needed)
1. Create a free account on [GoatCounter](https://goatcounter.com) (open-source, no cookies, instant setup).
2. In your GoatCounter settings, enable **"Allow public access to counter"**.
3. Pass `https://YOUR_https://goatcounter.com` to the `goatCounterJsonUrl` parameter.

---

## 🇵🇹 Português

Um componente elegante e autónomo de **patrocínio direto via Criptomoedas** para Flutter Web e Mobile.

Feito para programadores e criadores que querem monetizar as suas apps ou sites **sem intermediários, sem aprovações demoradas de redes de anúncios e sem pop-ups chatos de cookies (RGPD-friendly)**.

### ✨ Funcionalidades
* **Zero Intermediários:** O anunciante paga diretamente na tua carteira (BTC, USDT, USDC, SOL, Lightning ou qualquer outra moeda).
* **Métricas Públicas em Tempo Real (Sem Cookies):** Integração nativa opcional com o endpoint JSON público do [GoatCounter](https://goatcounter.com) (open-source e focado em privacidade) para provar o tráfego do teu site de forma transparente.
* **Totalmente Self-Service:** Ao clicar em *"Anuncie neste espaço"*, abre um modal onde o anunciante vê as métricas, copia o endereço da tua carteira com um clique e envia o título, link e TXID diretamente para ti.
* **Focado em Privacidade:** Sem scripts de rastreamento, sem cookies e sem iframes externos pesados.

### 📦 Instalação
Adiciona as dependências ao teu `pubspec.yaml`:

```yaml
dependencies:
  http: ^1.2.0
  url_launcher: ^6.2.0
```

Ou executa no terminal:
```bash
flutter pub add http url_launcher
```

### 🛠️ Como usar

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

### 📊 Como ativar métricas públicas sem aprovação
1. Cria uma conta gratuita no [GoatCounter](https://goatcounter.com) (não usa cookies nem precisa de aprovação).
2. Nas definições do teu painel GoatCounter, ativa a opção **"Allow public access to counter"**.
3. Passa o link `https://TEU_https://goatcounter.com` no parâmetro `goatCounterJsonUrl`.

---

## 📄 License / Licença
MIT — Free to use, modify, and distribute.
