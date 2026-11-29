import 'dart:js_interop';
import 'dart:typed_data';

import 'package:idb_shim/idb_shim.dart' as idb;
import 'package:idb_shim/idb_browser.dart' show idbFactoryWeb;
import 'package:web/web.dart' as web;

const String _databaseName = 'moving_my_way_local_media';
const String _storeName = 'uploaded_videos_v2';
const int _databaseVersion = 2;

final Map<String, String> _activeObjectUrls = <String, String>{};
Future<idb.Database>? _databaseFuture;

Future<idb.Database> _openDatabase() {
  return _databaseFuture ??= idbFactoryWeb.open(
    _databaseName,
    version: _databaseVersion,
    onUpgradeNeeded: (event) {
      final database = event.database;
      if (!database.objectStoreNames.contains(_storeName)) {
        database.createObjectStore(_storeName);
      }
    },
  );
}

/// Saves the raw video bytes in the browser's persistent IndexedDB storage.
Future<void> saveVideoBytes(
  String videoId,
  Uint8List bytes, {
  String mimeType = 'video/mp4',
}) async {
  if (videoId.isEmpty) {
    throw ArgumentError.value(videoId, 'videoId', 'Darf nicht leer sein.');
  }
  if (bytes.isEmpty) {
    throw ArgumentError('Die ausgewählte Videodatei enthält keine Daten.');
  }

  final database = await _openDatabase();
  final transaction = database.transaction(
    _storeName,
    idb.idbModeReadWrite,
  );
  await transaction.objectStore(_storeName).put(
        <String, Object>{
          'bytes': Uint8List.fromList(bytes),
          'mimeType': mimeType,
        },
        videoId,
      );
  await transaction.completed;
  _revokeObjectUrl(videoId);
}

/// Rehydrates the stored bytes as a browser Blob URL for video playback.
/// The returned URL is temporary and should be released when playback ends.
Future<String?> createPlaybackUrl(String videoId) async {
  final cachedUrl = _activeObjectUrls[videoId];
  if (cachedUrl != null) return cachedUrl;

  final database = await _openDatabase();
  final transaction = database.transaction(
    _storeName,
    idb.idbModeReadOnly,
  );
  final value = await transaction.objectStore(_storeName).getObject(videoId);
  await transaction.completed;

  if (value == null) return null;
  if (value is! Map || value['bytes'] is! Uint8List) {
    throw StateError(
      'Die gespeicherten Videodaten haben ein ungültiges Format. '
      'Bitte importiere das Video erneut.',
    );
  }

  final bytes = value['bytes'] as Uint8List;
  final mimeType = value['mimeType'] as String? ?? 'video/mp4';
  final blob = web.Blob(
    <web.BlobPart>[bytes.toJS].toJS,
    web.BlobPropertyBag(type: mimeType),
  );
  final url = web.URL.createObjectURL(blob);
  _activeObjectUrls[videoId] = url;
  return url;
}


void _revokeObjectUrl(String videoId) {
  final oldUrl = _activeObjectUrls.remove(videoId);
  if (oldUrl != null) web.URL.revokeObjectURL(oldUrl);
}

void releasePlaybackUrl(String videoId) => _revokeObjectUrl(videoId);

Future<void> deleteVideo(String videoId) async {
  final database = await _openDatabase();
  final transaction = database.transaction(
    _storeName,
    idb.idbModeReadWrite,
  );
  await transaction.objectStore(_storeName).delete(videoId);
  await transaction.completed;
  _revokeObjectUrl(videoId);
}

Future<void> clear() async {
  final database = await _openDatabase();
  final transaction = database.transaction(
    _storeName,
    idb.idbModeReadWrite,
  );
  await transaction.objectStore(_storeName).clear();
  await transaction.completed;

  for (final videoId in _activeObjectUrls.keys.toList()) {
    _revokeObjectUrl(videoId);
  }
}
