import 'package:encrypt/encrypt.dart';

class EncryptionHelper {
  static final key = Key.fromUtf8('1234567891234567');

  static final iv = IV.fromLength(16);

  static String encryptText(String text) {
    final encrypter = Encrypter(AES(key));

    final encrypted = encrypter.encrypt(text, iv: iv);

    return encrypted.base64;
  }
}
