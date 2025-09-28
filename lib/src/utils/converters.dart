import 'dart:convert';
import 'package:drift/drift.dart';

class EndpointConverter extends TypeConverter<Map<String, dynamic>, String> {
  const EndpointConverter();

  @override
  Map<String, dynamic> fromSql(String fromDb) {
    return jsonDecode(fromDb) as Map<String, dynamic>;
  }

  @override
  String toSql(Map<String, dynamic> value) {
    return jsonEncode(value);
  }
}
