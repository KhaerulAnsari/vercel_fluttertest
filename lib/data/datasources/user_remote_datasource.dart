import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/core/constants/logger.dart';
import 'package:supabase_test/data/models/response/user_model.dart';

class UserRemoteDatasource {
  final _client = Supabase.instance.client;

  Future<Either<String, String>> uploadImage(File imageFile) async {
    try {
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}${imageFile.path.split('.').last}';

      await _client.storage.from('profile-images').upload(fileName, imageFile);

      final imageUrl = _client.storage
          .from('profile-images')
          .getPublicUrl(fileName);

      return right(imageUrl);
    } catch (error) {
      return left("Failed to upload image: ${error.toString()}");
    }
  }

  Future<Either<String, String>> deleteImage(String imageUrl) async {
    try {
      final uri = Uri.parse(imageUrl);
      final fileName = uri.pathSegments.last;

      await _client.storage.from('profile-images').remove([fileName]);

      return right("Image deleted successfully");
    } catch (error) {
      return left("Failed to delete image: ${error.toString()}");
    }
  }

  Future<Either<String, String>> createUser(
    UserModel user,
    File? imageFile,
  ) async {
    try {
      final firebaseUser = FirebaseAuth.instance.currentUser;

      if (firebaseUser == null) {
        return left('Failed to create user: No authenticated user found.');
      }

      final existingUser = await _client
          .from('users')
          .select()
          .eq('firebase_uid', firebaseUser.uid)
          .maybeSingle();

      if (existingUser != null) return left("User already exists.");

      String? imageUrl;

      if (imageFile != null) {
        final uploadResult = await uploadImage(imageFile);
        imageUrl = uploadResult.fold((l) => null, (r) => r);
      }

      await _client.from('users').insert({
        'firebase_uid': user.key,
        'name': user.name,
        'phone': user.phone,
        'email': user.email,
        'profile_url': imageUrl,
      });

      return right("User created successfully");
    } on PostgrestException catch (e) {
      AppLogger().loggerFailure(
        tag: "UserRemoteDatasource",
        "Supabase error: ${e.message} | code: ${e.code} | details: ${e.details} | hint: ${e.hint}",
      );

      final code = e.code ?? '';

      late final String message;

      switch (code) {
        case '23505': // unique violation
          message = "User dengan data tersebut sudah ada.";
          break;

        case '23503': // foreign key violation
          message = "Relasi data tidak valid.";
          break;

        case '23502': // not null violation
          message = "Ada field wajib yang kosong.";
          break;

        case '42501': // permission denied / RLS
          message = "Tidak punya izin untuk menyimpan data.";
          break;

        default:
          message = "Supabase error: ${e.message}";
      }

      return left(message);
    } catch (e, stackTrace) {
      AppLogger().loggerFailure(
        tag: "UserRemoteDatasource",
        "Unexpected error: $e\n$stackTrace",
      );

      return left("Terjadi kesalahan tidak terduga.");
    }
  }

  Future<Either<String, UserModel>> getUser(String uuid) async {
    try {
      final response = await _client
          .from('users')
          .select()
          .eq('firebase_uid', uuid)
          .single();

      final user = UserModel.fromJson(response);

      return right(user);
    } catch (error) {
      return left("Failed to fetch user: ${error.toString()}");
    }
  }

  Future<Either<String, String>> updateUser({
    required UserModel user,
    File? imageFile,
  }) async {
    try {
      String? imageUrl;

      if (imageFile != null) {
        if (user.profilePicture.isNotEmpty) {
          await deleteImage(user.profilePicture);
        }

        final uploadResult = await uploadImage(imageFile);
        imageUrl = uploadResult.fold((l) => l, (r) => r);
      }

      // await _client
      //     .from('users')
      //     .update({
      //       'name': user.name,
      //       'phone': user.phone,
      //       'email': user.email,
      //       'profile_url': imageUrl,
      //     })
      //     .eq('firebase_uid', user.key);

      final data = {
        'name': user.name,
        'phone': user.phone,
        'email': user.email,
      };

      if (imageUrl != null) {
        data['profile_url'] = imageUrl;
      }

      await _client.from('users').update(data).eq('firebase_uid', user.key);

      AppLogger().loggerInfo(
        'Starting user update',
        tag: "UserRemoteDatasource",
        data: {
          "uuid": user.key,
          "user": user.toString(),
          "imageFile": imageUrl,
          "hasImageFile": imageFile != null,
        },
      );

      return right("User updated successfully");
    } catch (error) {
      return left("Failed to update user: ${error.toString()}");
    }
  }

  Future<Either<String, String>> deleteUser(String uuid) async {
    try {
      await _client.from('users').delete().eq('id', uuid);

      return right("User deleted successfully");
    } catch (error) {
      return left("Failed to delete user: ${error.toString()}");
    }
  }
}
