import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

const double resultImagePixelRatio = 3;

const List<String> _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String formatResultDate(DateTime date) =>
    '${date.day} ${_months[date.month - 1]} ${date.year}';

String resultFileName(DateTime date, {String prefix = 'disc-result'}) {
  String two(int value) => value.toString().padLeft(2, '0');
  return '$prefix-${date.year}-${two(date.month)}-${two(date.day)}.png';
}

Future<Uint8List> captureAsPng(GlobalKey boundaryKey) async {
  final boundary =
      boundaryKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: resultImagePixelRatio);
  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    if (data == null) {
      throw StateError('The image could not be encoded.');
    }
    return data.buffer.asUint8List();
  } finally {
    image.dispose();
  }
}

String formatResultDateTime(DateTime date) {
  final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final minute = date.minute.toString().padLeft(2, '0');
  final period = date.hour < 12 ? 'am' : 'pm';
  return '${formatResultDate(date)}, $hour:$minute $period';
}
