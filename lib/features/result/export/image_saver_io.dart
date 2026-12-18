import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

import 'image_saver.dart';

Future<SaveOutcome> saveResultImage(Uint8List bytes, String fileName) async {
  final result = await SharePlus.instance.share(
    ShareParams(
      files: [XFile.fromData(bytes, mimeType: 'image/png', name: fileName)],
      fileNameOverrides: [fileName],
      title: 'My DISC result',
    ),
  );
  return result.status == ShareResultStatus.dismissed
      ? SaveOutcome.dismissed
      : SaveOutcome.shared;
}
