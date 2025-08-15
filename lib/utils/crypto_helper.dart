import 'dart:math';
import 'dart:typed_data';

class CryptoHelper {
  const CryptoHelper._();

  static Future<Uint8List> randomBytes(int count) async {
    final Random random = Random.secure();

    final Uint8List randomBytesArray = Uint8List.fromList(
      List<int>.generate(count, (i) => random.nextInt(256)),
    );
    return randomBytesArray;
  }
}
