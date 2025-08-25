
import 'dart:io';

import 'package:image_picker/image_picker.dart';
Future<File?> pickImage() async {
  try {
    final ImagePicker picker = ImagePicker();

    // Try with explicit timeout
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
      imageQuality: 85,
    ).timeout(const Duration(seconds: 30), onTimeout: () {
      print('Image picker timeout');
      return null;
    });

    if (image != null) {
      print('Image picked successfully: ${image.path}');
      return File(image.path);
    } else {
      print('No image selected by user');
      return null;
    }
  } catch (e) {
    print('Error in pickImage: $e');
    print('Error type: ${e.runtimeType}');
    return null;
  }
}