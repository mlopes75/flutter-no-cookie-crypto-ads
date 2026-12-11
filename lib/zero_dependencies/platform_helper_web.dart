import 'dart:js_interop';

@JS('window.open')
external void _windowOpen(String url, String target);

@JS('fetch')
external JSPromise<JSAny?> _fetch(String url);

extension type _JSResponse(JSObject _) implements JSObject {
  external JSPromise<JSString> text();
}

Future<String?> nativeHttpGet(String url) async {
  try {
    final res = await _fetch(url).toDart;
    if (res != null) {
      final text = await (res as _JSResponse).text().toDart;
      return text.toDart;
    }
  } catch (_) {}
  return null;
}

void nativeOpenUrl(String url, void Function(String) onCopied) {
  _windowOpen(url, '_blank');
}
