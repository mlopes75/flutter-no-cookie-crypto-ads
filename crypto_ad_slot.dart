import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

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
  /// Se null, mostra o estado "Anuncie aqui"
  final CryptoAdData? activeAd;

  /// Carteiras aceites (ex: {'USDT (Polygon)': '0x...', 'BTC': 'bc1...'})
  final Map<String, String> cryptoWallets;

  /// Preço sugerido (ex: "15 USDT / semana")
  final String pricingInfo;

  /// E-mail para onde o anunciante envia o comprovativo (TXID)
  final String contactEmail;

  /// URL JSON público opcional do GoatCounter (ex: 'https://goatcounter.com')
  final String? goatCounterJsonUrl;

  /// Texto manual de métricas caso não uses GoatCounter
  final String? fallbackMetricsText;

  const CryptoAdSlot({
    super.key,
    this.activeAd,
    required this.cryptoWallets,
    this.pricingInfo = '15 USDT / semana',
    required this.contactEmail,
    this.goatCounterJsonUrl,
    this.fallbackMetricsText,
  });

  @override
  State<CryptoAdSlot> createState() => _CryptoAdSlotState();
}

class _CryptoAdSlotState extends State<CryptoAdSlot> {
  bool _hover = false;
  String? _liveViews;

  @override
  void initState() {
    super.initState();
    _fetchPublicMetrics();
  }

  Future<void> _fetchPublicMetrics() async {
    if (widget.goatCounterJsonUrl == null) return;
    try {
      final res = await http.get(Uri.parse(widget.goatCounterJsonUrl!));
      if (res.statusCode == 200) {
        final data = json.decode(res.body);
        if (mounted && data['count'] != null) {
          setState(() {
            _liveViews = '${data['count']} visualizações totais • Sem cookies';
          });
        }
      }
    } catch (_) {
// Falha silenciosa: mantém o fallbackMetricsText
    }
  }

  String? get _displayMetrics => _liveViews ?? widget.fallbackMetricsText;

  @override
  Widget build(BuildContext context) {
    final isOccupied = widget.activeAd != null;
    final title = isOccupied ? widget.activeAd!.title : 'Anuncie neste espaço (Cripto)';
    final subtitle = isOccupied
        ? widget.activeAd!.subtitle
        : 'Pagamento direto via Cripto • Sem intermediários • Zero cookies';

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
                launchUrl(Uri.parse(widget.activeAd!.targetUrl));
              } else {
                _abrirModalAnunciar(context);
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
                        if (_displayMetrics != null) ...[
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.bar_chart_rounded, size: 13, color: Colors.tealAccent),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  _displayMetrics!,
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

  void _abrirModalAnunciar(BuildContext context) {
    final titleCtrl = TextEditingController();
    final urlCtrl = TextEditingController();
    final txidCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.currency_bitcoin_rounded, color: Colors.tealAccent),
            SizedBox(width: 8),
            Expanded(child: Text('Patrocinar este espaço', style: TextStyle(fontSize: 18))),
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
                      const Text(
                        '📊 Métricas & Transparência (Sem Cookies)',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.tealAccent),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '• Audiência: ${_displayMetrics ?? "Tráfego direto e orgânico"}\n'
                            '• Valor sugerido: ${widget.pricingInfo}\n'
                            '• Privacidade: 100% livre de rastreadores',
                        style: const TextStyle(fontSize: 12.5, color: Colors.white70, height: 1.4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text('1. Envie o pagamento para uma das carteiras:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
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
                        tooltip: 'Copiar endereço',
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: entry.value));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Endereço ${entry.key} copiado!')),
                          );
                        },
                      ),
                    ],
                  ),
                )),
                const SizedBox(height: 14),
                const Text('2. Dados do seu anúncio:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 8),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Título curto do anúncio',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: urlCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Link de destino (https://...)',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: txidCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Hash da transação (TXID)',
                    border: OutlineInputBorder(),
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
            child: const Text('Cancelar'),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.send_rounded, size: 16),
            label: const Text('Enviar pedido'),
            onPressed: () {
              final subject = Uri.encodeComponent('Novo Anúncio Cripto - ${titleCtrl.text}');
              final body = Uri.encodeComponent(
                'Título: ${titleCtrl.text}\n'
                    'URL: ${urlCtrl.text}\n'
                    'TXID: ${txidCtrl.text}\n',
              );
              launchUrl(Uri.parse('mailto:${widget.contactEmail}?subject=$subject&body=$body'));
              Navigator.of(ctx).pop();
            },
          ),
        ],
      ),
    );
  }
}
