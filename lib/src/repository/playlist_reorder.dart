import 'playlist_repository.dart';

extension PlaylistReorder on PlaylistRepository {
  /// Reorder songs in a playlist
  /// [playlistId] - playlist to reorder
  /// [newOrder] - list of playlist entry IDs in desired order
  Future<void> reorderPlaylistSongs({
    required int playlistId,
    required List<int> newOrder,
  }) async {
    // Optional: check playlist exists
    final playlist = await getPlaylistById(playlistId);
    if (playlist == null) throw Exception("Playlist not found");

    await db.playlistEntryDao.reorderSongs(playlistId, newOrder);
  }
}
