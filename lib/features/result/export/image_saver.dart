import 'dart:typed_data';
import 'dart:ui';

import 'image_saver_io.dart'
    if (dart.library.js_interop) 'image_saver_web.dart'
    as platform;

enum SaveOutcome { downloaded, shared, dismissed }

bool get usesShareSheet => platform.usesShareSheet;

Future<SaveOutcome> saveResultImage(
  Uint8List bytes,
  String fileName, {
  Rect? origin,
}) => platform.saveResultImage(bytes, fileName, origin: origin);
