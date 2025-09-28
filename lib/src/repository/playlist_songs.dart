import '../database/database.dart';
import 'playlist_repository.dart';

extension PlaylistSongs on PlaylistRepository {
  /// Add a song to a local playlist
  Future<int> addSongToLocalPlaylist({
    required int playlistId,
    required int songId,
    int? position,
  }) async {
    final playlist = await getPlaylistById(playlistId);
    if (playlist == null || !playlist.isLocal) {
      throw Exception("Playlist not found or is remote");
    }
    return db.playlistEntryDao.addSongToPlaylist(
      playlistId: playlistId,
      songId: songId,
      position: position,
    );
  }

  /// Get songs of a local playlist
  Future<List<PlaylistEntry>> getSongsOfLocalPlaylist(int playlistId) {
    return db.playlistEntryDao.getSongsForPlaylist(playlistId);
  }
}
