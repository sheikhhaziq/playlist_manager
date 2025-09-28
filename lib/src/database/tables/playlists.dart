import 'package:drift/drift.dart';

import '../../utils/converters.dart';
import '../enums.dart';

class Playlists extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get title => text()();

  /// Local vs remote
  BoolColumn get isLocal => boolean().withDefault(const Constant(true))();

  /// Source (ytmusic, jiosaavn, local, etc.)
  TextColumn get source => textEnum<MusicProvider>().nullable()();

  /// Unique identifiers
  TextColumn get remoteId => text().nullable()();
  TextColumn get endpoint => text().map(const EndpointConverter()).nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
