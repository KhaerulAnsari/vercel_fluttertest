import 'dart:io';

import 'package:image_picker/image_picker.dart';

class ImagePickerHelper {
  static Future<File?> pickImage(ImageSource imageSource) async {
    final picked = await ImagePicker().pickImage(source: imageSource);

    if (picked != null) {
      return File(picked.path);
    }

    return null;
  }
}
