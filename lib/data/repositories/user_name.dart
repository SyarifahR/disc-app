import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'preferences.dart';

class UserNameController extends Notifier<String> {
  static const String _key = 'user_name';
  static const int maxLength = 40;

  @override
  String build() => ref.watch(sharedPreferencesProvider).getString(_key) ?? '';

  Future<void> save(String value) async {
    final name = clean(value);
    if (name == state) return;
    state = name;
    final prefs = ref.read(sharedPreferencesProvider);
    if (name.isEmpty) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, name);
    }
  }

  static String clean(String value) {
    final name = value.trim().replaceAll(RegExp(r'\s+'), ' ');
    return name.length > maxLength ? name.substring(0, maxLength) : name;
  }
}

final userNameProvider = NotifierProvider<UserNameController, String>(
  UserNameController.new,
);
