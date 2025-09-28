import 'package:drift/drift.dart';

import '../database/database.dart';
import '../database/enums.dart';

class PlaylistRepository {
  final PlaylistDatabase db;
  PlaylistRepository(this.db);

  Future<int> createLocalPlaylist(String title) {
    return db.playlistDao.insertPlaylist(
      PlaylistsCompanion.insert(title: title, isLocal: Value(true)),
    );
  }

  Future<int> createRemotePlaylist({
    required MusicProvider source,
    String? remoteId,
    Map<String, dynamic>? endpoint,
    required String title,
  }) {
    return db.playlistDao.insertPlaylist(
      PlaylistsCompanion.insert(
        title: title,
        isLocal: const Value(false),
        source: Value(source),
        remoteId: remoteId != null ? Value(remoteId) : const Value.absent(),
        endpoint: endpoint != null ? Value(endpoint) : const Value.absent(),
      ),
    );
  }

  Future<Playlist?> getPlaylistById(int id) {
    return db.playlistDao.getPlaylistById(id);
  }

  Future<List<Playlist>> getAllPlaylists() => db.playlistDao.getAllPlaylists();
  Stream<List<Playlist>> watchAllPlaylists() =>
      db.playlistDao.watchAllPlaylists();
}
