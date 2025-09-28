import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:playlist_manager/src/database/daos/playlist_entry_dao.dart';
import '../utils/converters.dart';
import 'enums.dart';
import 'tables/playlists.dart';
import 'tables/songs.dart';
import 'tables/playlist_entries.dart';
import 'daos/playlist_dao.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [Playlists, Songs, PlaylistEntries],
  daos: [PlaylistDao, PlaylistEntryDao],
)
class PlaylistDatabase extends _$PlaylistDatabase {
  /// For prod
  PlaylistDatabase([QueryExecutor? executor])
    : super(executor ?? _openConnection());

  /// Special constructor for tests (always in-memory, isolated)
  factory PlaylistDatabase.forTesting() {
    return PlaylistDatabase(NativeDatabase.memory(logStatements: true));
  }
  static QueryExecutor _openConnection() {
    // Use NativeDatabase with file storage
    return driftDatabase(name: "PlaylistManager");
  }

  @override
  int get schemaVersion => 1;
}
