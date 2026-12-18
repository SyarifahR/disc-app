import 'dart:typed_data';

import 'image_saver_io.dart'
    if (dart.library.js_interop) 'image_saver_web.dart'
    as platform;

enum SaveOutcome { downloaded, shared, dismissed }

Future<SaveOutcome> saveResultImage(Uint8List bytes, String fileName) =>
    platform.saveResultImage(bytes, fileName);
