import 'dart:convert';

import 'package:dart_flow/flow.dart';
import 'package:tred_mobile_core/core/storage/cache_storage.dart';

class SharedPrefsCacheFlow<T> extends CacheFlow<T> {
  SharedPrefsCacheFlow({
    required this.key,
    required this.fromJson,
    required this.toJson,
    required CacheStorage storage,
  }) : _storage = storage;

  final String key;

  /// Deserializes a cached value. The [json] argument may be a [Map] (single
  /// object) or a [List] (collection), depending on how [toJson] encodes it.
  final T Function(dynamic json) fromJson;

  /// Serializes [value] to a JSON-encodable form (Map or List).
  final dynamic Function(T value) toJson;

  final CacheStorage _storage;

  static const String _ageSuffix = ':age';

  @override
  Future<void> write(T data) async {
    await _storage.write(key, jsonEncode(toJson(data)));
    await _storage.write(
      '$key$_ageSuffix',
      DateTime.now().millisecondsSinceEpoch.toString(),
    );
  }

  @override
  Future<T?> read() async {
    final raw = await _storage.read(key);
    if (raw == null) return null;
    return fromJson(jsonDecode(raw));
  }

  @override
  Future<Duration> cacheAge() async {
    final ts = await _storage.read('$key$_ageSuffix');
    if (ts == null) return const Duration(days: 365);
    final savedAt = DateTime.fromMillisecondsSinceEpoch(int.parse(ts));
    return DateTime.now().difference(savedAt);
  }
}
