import 'package:drift/drift.dart';
import '../../utils/converters.dart';
import '../enums.dart';

class Songs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get artist => text().nullable()();
  IntColumn get durationMs => integer().nullable()();
  TextColumn get source => textEnum<MusicProvider>()();
  TextColumn get endpoint => text().map(const EndpointConverter()).nullable()();
  TextColumn get thumbnailUrl => text().nullable()();
}
