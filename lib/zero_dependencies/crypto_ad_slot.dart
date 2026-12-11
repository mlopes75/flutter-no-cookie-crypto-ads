import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CryptoAdData {
  final String title;
  final String subtitle;
  final String targetUrl;
  final String? badgeText;

  const CryptoAdData({
    required this.title,
    required this.subtitle,
    required this.targetUrl,
    this.badgeText = 'SPONSOR',
  });
}

class CryptoAdSlot extends StatefulWidget {
  /// If null, displays the "Advertise here" state
  final CryptoAdData? activeAd;

  /// Accepted crypto wallets (e.g., {'USDT (Polygon)': '0x...', 'BTC': 'bc1...'})
  final Map<String, String> cryptoWallets;

  /// Pricing info (e.g., "15 USDT / week")
  final String pricingInfo;

  /// Contact email where advertisers send their TXID
  final String contactEmail;

  /// Public metrics text (e.g., "12.4k monthly views • 100% No Cookies")
  final String? metricsText;

  /// Optional custom URL opener (e.g., using url_launcher).
  /// If omitted, copies the URL to clipboard with a confirmation SnackBar.
  final void Function(String url)? onOpenUrl;

  /// Language toggle ('en' or 'pt')
  final String language;

  const CryptoAdSlot({
    super.key,
    this.activeAd,
    required this.cryptoWallets,
    this.pricingInfo = '15 USDT / week',
    required this.contactEmail,
    this.metricsText,
    this.onOpenUrl,
    this.language = 'en',
  });

  @override
  State<CryptoAdSlot> createState() => _CryptoAdSlotState();
}

class _CryptoAdSlotState extends State<CryptoAdSlot> {
  bool _hover = false;

  bool get _isPt => widget.language.toLowerCase().startsWith('pt');

  void _handleUrl(String url) {
    if (widget.onOpenUrl != null) {
      widget.onOpenUrl!(url);
      return;
    }

    Clipboard.setData(ClipboardData(text: url));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isPt ? 'Link copiado: $url' : 'Link copied: $url'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isOccupied = widget.activeAd != null;
    final title = isOccupied
        ? widget.activeAd!.title
        : (_isPt ? 'Anuncie neste espaço (Cripto)' : 'Advertise in this slot (Crypto)');
    final subtitle = isOccupied
        ? widget.activeAd!.subtitle
        : (_isPt
        ? 'Pagamento direto via Cripto • Sem intermediários • Zero cookies'
        : 'Direct Crypto payment • No middlemen • Zero cookies');

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hover = true),
          onExit: (_) => setState(() => _hover = false),
          child: GestureDetector(
            onTap: () {
              if (isOccupied) {
                _handleUrl(widget.activeAd!.targetUrl);
              } else {
                _openSponsorModal(context);
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: _hover
                      ? [
                    const Color(0xFF0D9488).withValues(alpha: 0.28),
                    const Color(0xFF1E293B).withValues(alpha: 0.95),
                  ]
                      : [
                    const Color(0xFF0D9488).withValues(alpha: 0.14),
                    const Color(0xFF0F172A).withValues(alpha: 0.85),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: _hover
                      ? Colors.tealAccent.withValues(alpha: 0.7)
                      : const Color(0xFF0D9488).withValues(alpha: 0.35),
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D9488).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isOccupied ? Icons.rocket_launch_rounded : Icons.currency_bitcoin_rounded,
                      color: Colors.tealAccent,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _buildBadge(isOccupied ? (widget.activeAd!.badgeText ?? 'AD') : 'CRYPTO AD'),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Colors.white.withValues(alpha: 0.72),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (widget.metricsText != null) ...[
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.bar_chart_rounded, size: 13, color: Colors.tealAccent),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  widget.metricsText!,
                                  style: const TextStyle(fontSize: 11, color: Colors.tealAccent),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: _hover ? Colors.tealAccent : Colors.white54,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.tealAccent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: Colors.tealAccent,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  void _openSponsorModal(BuildContext context) {
    final titleCtrl = TextEditingController();
    final urlCtrl = TextEditingController();
    final txidCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.currency_bitcoin_rounded, color: Colors.tealAccent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _isPt ? 'Patrocinar este espaço' : 'Sponsor this slot',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 440,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isPt
                            ? '📊 Métricas & Transparência (Sem Cookies)'
                            : '📊 Metrics & Transparency (No Cookies)',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13, color: Colors.tealAccent),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _isPt
                            ? '• Audiência: ${widget.metricsText ?? "Tráfego direto e orgânico"}\n'
                            '• Valor sugerido: ${widget.pricingInfo}\n'
                            '• Privacidade: 100% livre de rastreadores'
                            : '• Audience: ${widget.metricsText ?? "Direct & organic traffic"}\n'
                            '• Suggested rate: ${widget.pricingInfo}\n'
                            '• Privacy: 100% tracker-free',
                        style: const TextStyle(fontSize: 12.5, color: Colors.white70, height: 1.4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _isPt
                      ? '1. Envie o pagamento para uma das carteiras:'
                      : '1. Send payment to one of the wallets:',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 8),
                ...widget.cryptoWallets.entries.map((entry) => Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(entry.key,
                                style: const TextStyle(
                                    fontSize: 11, fontWeight: FontWeight.bold, color: Colors.tealAccent)),
                            Text(entry.value,
                                style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
                                overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        tooltip: _isPt ? 'Copiar endereço' : 'Copy address',
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: entry.value));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(_isPt
                                  ? 'Endereço ${entry.key} copiado!'
                                  : '${entry.key} address copied!'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                )),
                const SizedBox(height: 14),
                Text(
                  _isPt ? '2. Dados do seu anúncio:' : '2. Your ad details:',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: titleCtrl,
                  decoration: InputDecoration(
                    labelText: _isPt ? 'Título curto do anúncio' : 'Short ad title',
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: urlCtrl,
                  decoration: InputDecoration(
                    labelText: _isPt ? 'Link de destino (https://...)' : 'Target URL (https://...)',
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: txidCtrl,
                  decoration: InputDecoration(
                    labelText: _isPt ? 'Hash da transação (TXID)' : 'Transaction Hash (TXID)',
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(_isPt ? 'Cancelar' : 'Cancel'),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.copy_all_rounded, size: 16),
            label: Text(_isPt ? 'Copiar pedido e E-mail' : 'Copy details & Email'),
            onPressed: () {
              final summary = 'To: ${widget.contactEmail}\n'
                  'Title: ${titleCtrl.text}\n'
                  'URL: ${urlCtrl.text}\n'
                  'TXID: ${txidCtrl.text}';
              Clipboard.setData(ClipboardData(text: summary));
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(_isPt
                      ? 'Dados e e-mail (${widget.contactEmail}) copiados! Cole no seu e-mail para enviar.'
                      : 'Details & email (${widget.contactEmail}) copied! Paste in your email client to send.'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
