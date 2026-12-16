import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

/// Generates stable client-side IDs offline (Architecture.md ADR-006).
abstract interface class IdGenerator {
  String nextId();
}

@LazySingleton(as: IdGenerator)
final class UuidGenerator implements IdGenerator {
  const UuidGenerator();

  static const Uuid _uuid = Uuid();

  @override
  String nextId() => _uuid.v4();
}
