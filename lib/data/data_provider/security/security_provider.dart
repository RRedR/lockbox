import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:lockbox/data/model/vault_entity.dart';
import 'package:lockbox/domain/model/vault.dart';
import 'package:lockbox/utils/crypto_helper.dart';

class SecurityProvider {
  const SecurityProvider();

  Future<VaultEntity> encryptVault({
    required Vault vault,
    required String masterPassword,
  }) async {
    // Generate salt for key derivation
    final Uint8List salt = await CryptoHelper.randomBytes(saltLength);

    // Derive key using PBKDF2
    final Pbkdf2 pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iterations,
      bits: bits,
    );
    final SecretKey secretKey = await pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(masterPassword)),
      nonce: salt,
    );

    final String vaultJson = jsonEncode(vault.toJson());

    // Encrypt using AES-GCM
    final AesGcm algorithm = AesGcm.with256bits();
    final Uint8List nonce = await CryptoHelper.randomBytes(
      AesGcm.defaultNonceLength,
    ); // 12 bytes for GCM
    final SecretBox secretBox = await algorithm.encrypt(
      utf8.encode(vaultJson),
      secretKey: secretKey,
      nonce: nonce,
    );

    return VaultEntity(
      id: vault.id,
      text: Uint8List.fromList(secretBox.cipherText),
      nonce: Uint8List.fromList(secretBox.nonce),
      tag: Uint8List.fromList(secretBox.mac.bytes),
      salt: salt,
    );
  }

  Future<Vault> decryptVault(
    VaultEntity vaultEntity,
    String masterPassword,
  ) async {
    // Decode base64 fields
    final Uint8List salt = vaultEntity.salt;
    final Uint8List nonce = vaultEntity.nonce;
    final Uint8List ciphertext = vaultEntity.text;
    final Uint8List tag = vaultEntity.tag;

    // Derive key using PBKDF2
    final Pbkdf2 pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iterations,
      bits: bits,
    );
    final SecretKey secretKey = await pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(masterPassword)),
      nonce: salt,
    );

    // Decrypt using AES-GCM
    final AesGcm algorithm = AesGcm.with256bits();
    final SecretBox secretBox = SecretBox(
      ciphertext,
      nonce: nonce,
      mac: Mac(tag),
    );
    final List<int> clearText = await algorithm.decrypt(
      secretBox,
      secretKey: secretKey,
    );

    return Vault.fromJson(jsonDecode(utf8.decode(clearText)));
  }

  static const int saltLength = 16;
  static const int iterations = 100000;
  static const int bits = 256;
}
