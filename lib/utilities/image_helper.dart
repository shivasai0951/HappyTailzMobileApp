import 'dart:io';
import 'package:image/image.dart' as img;

class ImageHelper {
  static Future<File> compressImage(File file, {int maxWidth = 800, int quality = 80}) async {
    final image = img.decodeImage(file.readAsBytesSync())!;
    final resized = img.copyResize(image, width: maxWidth);
    final compressedFile = File(file.path)
      ..writeAsBytesSync(img.encodeJpg(resized, quality: quality));
    return compressedFile;
  }
}
