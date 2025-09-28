import 'package:drift/drift.dart' hide isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:playlist_manager/src/database/database.dart';
import 'package:playlist_manager/src/database/enums.dart';
import 'package:playlist_manager/src/repository/playlist_reorder.dart';
import 'package:playlist_manager/src/repository/playlist_repository.dart';
import 'package:playlist_manager/src/repository/playlist_songs.dart';

void main() {
  late PlaylistDatabase db;
  late PlaylistRepository repo;

  setUp(() {
    db = PlaylistDatabase.forTesting();
    repo = PlaylistRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('Create local playlist', () async {
    final playlistId = await repo.createLocalPlaylist("Offline Mix");
    final playlist = await repo.getPlaylistById(playlistId);

    expect(playlist, isNotNull);
    expect(playlist!.title, "Offline Mix");
    expect(playlist.isLocal, true);
  });

  test('Add song to local playlist', () async {
    // Create playlist
    final playlistId = await repo.createLocalPlaylist("Favorites");

    // Insert song directly into Songs table
    final songId = await db
        .into(db.songs)
        .insert(
          SongsCompanion.insert(
            title: "Song 1",
            source: MusicProvider.local,
            durationMs: Value(180000),
          ),
        );

    // Add song to playlist
    await repo.addSongToLocalPlaylist(
      playlistId: playlistId,
      songId: songId,
      position: 0,
    );

    // Fetch songs in playlist
    final entries = await repo.getSongsOfLocalPlaylist(playlistId);

    expect(entries.length, 1);
    expect(entries.first.songId, songId);
    expect(entries.first.playlistId, playlistId);
    expect(entries.first.position, 0);
  });

  test('Cannot add song to remote playlist', () async {
    // Create remote playlist
    final playlistId = await repo.createRemotePlaylist(
      source: MusicProvider.ytmusic,
      endpoint: {"browseId": "VLPL123"},
      title: "YT Mix",
    );

    // Insert song directly
    final songId = await db
        .into(db.songs)
        .insert(
          SongsCompanion.insert(
            title: "Song 1",
            source: MusicProvider.local,
            durationMs: Value(180000),
          ),
        );

    // Should throw exception
    expect(
      () async => await repo.addSongToLocalPlaylist(
        playlistId: playlistId,
        songId: songId,
      ),
      throwsException,
    );
  });

  test('Reorder songs in a playlist', () async {
    final playlistId = await repo.createLocalPlaylist("Reorder Test");

    // Insert songs and add to playlist
    final songIdA = await db
        .into(db.songs)
        .insert(
          SongsCompanion.insert(
            title: "Song A",
            source: MusicProvider.local,
            durationMs: Value(180000),
          ),
        );
    await repo.addSongToLocalPlaylist(
      playlistId: playlistId,
      songId: songIdA,
      position: 0,
    );

    final songIdB = await db
        .into(db.songs)
        .insert(
          SongsCompanion.insert(
            title: "Song B",
            source: MusicProvider.local,
            durationMs: Value(180000),
          ),
        );
    await repo.addSongToLocalPlaylist(
      playlistId: playlistId,
      songId: songIdB,
      position: 1,
    );

    final songIdC = await db
        .into(db.songs)
        .insert(
          SongsCompanion.insert(
            title: "Song C",
            source: MusicProvider.local,
            durationMs: Value(180000),
          ),
        );
    await repo.addSongToLocalPlaylist(
      playlistId: playlistId,
      songId: songIdC,
      position: 2,
    );

    // Verify initial order by songId
    var entries = await repo.getSongsOfLocalPlaylist(playlistId);
    expect(entries.map((e) => e.songId).toList(), [songIdA, songIdB, songIdC]);

    // Reorder using PlaylistEntry IDs
    final newOrder = [entries[2].id, entries[0].id, entries[1].id];
    await repo.reorderPlaylistSongs(playlistId: playlistId, newOrder: newOrder);

    // Verify new order by songId
    entries = await repo.getSongsOfLocalPlaylist(playlistId);
    expect(entries.map((e) => e.songId).toList(), [songIdC, songIdA, songIdB]);
  });
}
