import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseStorageHelper {
  final SupabaseClient _client;

  SupabaseStorageHelper(this._client);

  Future<Either<String, String>> uploadImage({
    required File imageFile,
    required String bucket,
  }) async {
    try {
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}${imageFile.path.split('.').last}';

      await _client.storage.from(bucket).upload(fileName, imageFile);

      final imageUrl = _client.storage.from(bucket).getPublicUrl(fileName);

      return right(imageUrl);
    } catch (error) {
      return left("Failed to upload image: ${error.toString()}");
    }
  }

  Future<Either<String, String>> deleteImage({
    required String imageUrl,
    required String bucket,
  }) async {
    try {
      final uri = Uri.parse(imageUrl);
      final fileName = uri.pathSegments.last;

      await _client.storage.from(bucket).remove([fileName]);

      return right("Image deleted successfully");
    } catch (error) {
      return left("Failed to delete image: ${error.toString()}");
    }
  }
}
