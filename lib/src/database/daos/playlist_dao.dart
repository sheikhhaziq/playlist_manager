import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/playlists.dart';

part 'playlist_dao.g.dart';

@DriftAccessor(tables: [Playlists])
class PlaylistDao extends DatabaseAccessor<PlaylistDatabase>
    with _$PlaylistDaoMixin {
  PlaylistDao(super.db);

  Future<int> insertPlaylist(PlaylistsCompanion playlist) =>
      into(playlists).insert(playlist);

  Future<Playlist?> getPlaylistById(int id) {
    return (select(
      playlists,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<List<Playlist>> getAllPlaylists() => select(playlists).get();

  Stream<List<Playlist>> watchAllPlaylists() => select(playlists).watch();
}
