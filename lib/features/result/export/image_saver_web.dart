import 'dart:js_interop';
import 'dart:typed_data';
import 'dart:ui';

import 'package:web/web.dart' as web;

import 'image_saver.dart';

final RegExp _mobileAgent = RegExp('iPhone|iPad|iPod|Android');

bool get _isMobileBrowser {
  final navigator = web.window.navigator;
  final agent = navigator.userAgent;
  final isIpadDesktopMode =
      agent.contains('Macintosh') && navigator.maxTouchPoints > 1;
  return _mobileAgent.hasMatch(agent) || isIpadDesktopMode;
}

bool get usesShareSheet {
  if (!_isMobileBrowser) return false;
  try {
    final probe = web.File(
      [Uint8List(0).toJS].toJS,
      'probe.png',
      web.FilePropertyBag(type: 'image/png'),
    );
    return web.window.navigator.canShare(web.ShareData(files: [probe].toJS));
  } catch (_) {
    return false;
  }
}

Future<SaveOutcome> saveResultImage(
  Uint8List bytes,
  String fileName, {
  Rect? origin,
}) async {
  if (_isMobileBrowser) {
    final shared = await _share(bytes, fileName);
    if (shared != null) return shared;
  }
  _download(bytes, fileName);
  return SaveOutcome.downloaded;
}

Future<SaveOutcome?> _share(Uint8List bytes, String fileName) async {
  final file = web.File(
    [bytes.toJS].toJS,
    fileName,
    web.FilePropertyBag(type: 'image/png'),
  );
  final data = web.ShareData(files: [file].toJS);
  final navigator = web.window.navigator;
  try {
    if (!navigator.canShare(data)) return null;
    await navigator.share(data).toDart;
    return SaveOutcome.shared;
  } catch (error) {
    if (error.toString().contains('AbortError')) return SaveOutcome.dismissed;
    return null;
  }
}

void _download(Uint8List bytes, String fileName) {
  final blob = web.Blob(
    [bytes.toJS].toJS,
    web.BlobPropertyBag(type: 'image/png'),
  );
  final url = web.URL.createObjectURL(blob);
  final link = web.HTMLAnchorElement()
    ..href = url
    ..download = fileName
    ..style.display = 'none';
  web.document.body!.append(link);
  link.click();
  link.remove();
  Future<void>.delayed(
    const Duration(seconds: 1),
    () => web.URL.revokeObjectURL(url),
  );
}
