import 'package:playlist_manager/playlist_manager.dart';
import 'package:playlist_manager/src/database/database.dart';

void main() async {
  final db = PlaylistDatabase();
  final repo = PlaylistRepository(db);

  final id = await repo.createLocalPlaylist("My Mix");
  print("Created local playlist: $id");

  final yt = await repo.createRemotePlaylist(
    source: MusicProvider.ytmusic,
    endpoint: {"browseId": "jjvckwcouewgockvqeh"},
    title: "Chill Mix",
  );
  print("Created remote playlist: $yt");
}
