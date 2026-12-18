import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/result_record.dart';
import '../../data/repositories/result_repository.dart';

Future<void> saveResult(
  ProviderContainer container,
  ScaffoldMessengerState messenger,
  ResultRecord record,
) async {
  try {
    await container.read(resultRepositoryProvider).save(record);
    container.invalidate(historyProvider);
  } catch (_) {
    messenger.showSnackBar(
      const SnackBar(
        content: Text(
          'Your result could not be saved to history. Check your '
          'connection and try again later.',
        ),
      ),
    );
  }
}
