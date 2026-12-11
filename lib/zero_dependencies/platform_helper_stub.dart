import 'package:flutter/services.dart';

Future<String?> nativeHttpGet(String url) async => null;

void nativeOpenUrl(String url, void Function(String) onCopied) {
  Clipboard.setData(ClipboardData(text: url));
  onCopied(url);
}
