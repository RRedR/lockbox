import 'dart:typed_data';

import 'package:hive/hive.dart';

part 'vault_entity.g.dart';

@HiveType(typeId: 0)
class VaultEntity {
  VaultEntity({
    required this.id,
    required this.text,
    required this.nonce,
    required this.tag,
    required this.salt,
  });

  @HiveField(0)
  final String id;
  @HiveField(1)
  final Uint8List text;
  @HiveField(2)
  final Uint8List nonce;
  @HiveField(3)
  final Uint8List tag;
  @HiveField(4)
  final Uint8List salt;
}
