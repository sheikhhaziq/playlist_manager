import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/playlist_entries.dart';

part 'playlist_entry_dao.g.dart';

@DriftAccessor(tables: [PlaylistEntries])
class PlaylistEntryDao extends DatabaseAccessor<PlaylistDatabase>
    with _$PlaylistEntryDaoMixin {
  PlaylistEntryDao(super.db);

  /// Add a song to a playlist
  Future<int> addSongToPlaylist({
    required int playlistId,
    required int songId,
    int? position,
  }) {
    return into(playlistEntries).insert(
      PlaylistEntriesCompanion.insert(
        playlistId: playlistId,
        songId: songId,
        position: position ?? 0,
      ),
    );
  }

  /// Get all songs for a playlist
  Future<List<PlaylistEntry>> getSongsForPlaylist(int playlistId) {
    return (select(playlistEntries)
          ..where((tbl) => tbl.playlistId.equals(playlistId))
          ..orderBy([(tbl) => OrderingTerm(expression: tbl.position)]))
        .get();
  }

  /// Reorder songs in a playlist
  /// [newOrder] should be a list of PlaylistEntry IDs in the desired order
  Future<void> reorderSongs(int playlistId, List<int> newOrder) async {
    for (var i = 0; i < newOrder.length; i++) {
      await (update(playlistEntries)..where(
            (tbl) =>
                tbl.id.equals(newOrder[i]) & tbl.playlistId.equals(playlistId),
          ))
          .write(PlaylistEntriesCompanion(position: Value(i)));
    }
  }
}
