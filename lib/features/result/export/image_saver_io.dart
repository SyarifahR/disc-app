import 'dart:typed_data';
import 'dart:ui';

import 'package:share_plus/share_plus.dart';

import 'image_saver.dart';

bool get usesShareSheet => true;

Future<SaveOutcome> saveResultImage(
  Uint8List bytes,
  String fileName, {
  Rect? origin,
}) async {
  final result = await SharePlus.instance.share(
    ShareParams(
      files: [XFile.fromData(bytes, mimeType: 'image/png', name: fileName)],
      fileNameOverrides: [fileName],
      title: 'My quiz result',
      sharePositionOrigin: origin,
    ),
  );
  return result.status == ShareResultStatus.dismissed
      ? SaveOutcome.dismissed
      : SaveOutcome.shared;
}
