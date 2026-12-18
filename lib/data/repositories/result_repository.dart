import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/result_record.dart';
import '../firebase/firebase_config.dart';
import 'preferences.dart';

abstract class ResultRepository {
  Future<ResultRecord> save(ResultRecord record);

  Future<List<ResultRecord>> list();

  Future<void> delete(String id);
}

class FirestoreResultRepository implements ResultRepository {
  FirestoreResultRepository(this._auth, this._db);

  static const String usersCollection = 'disc_users';
  static const String resultsCollection = 'results';
  static const int historyLimit = 100;

  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  Future<String> _userId() async {
    final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user;
    if (user == null) throw StateError('Anonymous sign-in failed.');
    return user.uid;
  }

  CollectionReference<Map<String, dynamic>> _results(String userId) =>
      _db.collection(usersCollection).doc(userId).collection(resultsCollection);

  @override
  Future<ResultRecord> save(ResultRecord record) async {
    final userId = await _userId();
    final doc = await _results(userId).add({
      ...record.toInsertJson(),
      'user_id': userId,
      'created_at': FieldValue.serverTimestamp(),
    });
    return record.withId(doc.id);
  }

  @override
  Future<List<ResultRecord>> list() async {
    final userId = await _userId();
    final snapshot = await _results(userId)
        .orderBy('created_at', descending: true)
        .limit(historyLimit)
        .get();
    return [
      for (final doc in snapshot.docs)
        if (doc.data()['created_at'] case final Timestamp createdAt)
          ResultRecord.fromJson({
            ...doc.data(),
            'id': doc.id,
            'created_at': createdAt.toDate().toUtc().toIso8601String(),
          }),
    ];
  }

  @override
  Future<void> delete(String id) async {
    final userId = await _userId();
    await _results(userId).doc(id).delete();
  }
}

class LocalResultRepository implements ResultRepository {
  LocalResultRepository(this._prefs);

  static const String _key = 'local_results';

  final SharedPreferences _prefs;

  List<Map<String, dynamic>> _read() {
    final raw = _prefs.getString(_key);
    if (raw == null) return [];
    return [
      for (final item in jsonDecode(raw) as List) item as Map<String, dynamic>,
    ];
  }

  @override
  Future<ResultRecord> save(ResultRecord record) async {
    final saved = record.withId(
      '${record.createdAt.microsecondsSinceEpoch}-${record.kind.name}',
    );
    await _prefs.setString(_key, jsonEncode([saved.toJson(), ..._read()]));
    return saved;
  }

  @override
  Future<List<ResultRecord>> list() async {
    final records = _read().map(ResultRecord.fromJson).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return records;
  }

  @override
  Future<void> delete(String id) async {
    final remaining = [
      for (final item in _read())
        if (item['id'] != id) item,
    ];
    await _prefs.setString(_key, jsonEncode(remaining));
  }
}

final resultRepositoryProvider = Provider<ResultRepository>((ref) {
  if (FirebaseConfig.isConfigured) {
    return FirestoreResultRepository(
      FirebaseAuth.instance,
      FirebaseFirestore.instance,
    );
  }
  return LocalResultRepository(ref.watch(sharedPreferencesProvider));
});

final historyProvider = FutureProvider.autoDispose<List<ResultRecord>>(
  (ref) => ref.watch(resultRepositoryProvider).list(),
);
