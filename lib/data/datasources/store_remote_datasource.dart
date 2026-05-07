import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/core/constants/failure.dart';
import 'package:supabase_test/core/constants/failure_helper.dart';
import 'package:supabase_test/core/constants/logger.dart';
import 'package:supabase_test/core/constants/supabase_storage_helper.dart';
import 'package:supabase_test/data/models/response/category_shop.dart';
import 'package:supabase_test/data/models/response/store_model.dart';

class StoreRemoteDatasource {
  final _client = Supabase.instance.client;

  Future<Either<Failure, List<CategoryShop>>> getCategoryStore() async {
    try {
      // final response = await _client
      //     .from('category')
      //     .select()
      //     .eq('id', id)
      //     .single();

      final response = await _client
          .from('category')
          .select()
          .order('created_at', ascending: false);

      final categorys = List<CategoryShop>.from(
        response.map((e) => CategoryShop.fromJson(e)),
      );

      return right(categorys);
    } on PostgrestException catch (e) {
      return left(
        ServerFailure(
          "Supabase error: ${e.message} | code: ${e.code} | details: ${e.details} | hint: ${e.hint}",
        ),
      );
    } on SocketException {
      return left(NetworkFailure("Pastikan anda terhubung dengan internet."));
    } catch (error) {
      return left(
        UnknownFailure("Failed to fetch category shop: ${error.toString()}"),
      );
    }
  }

  Future<Either<Failure, String>> createStore(
    StoreModel store,
    File? imageFile,
  ) async {
    try {
      String? imageUrl;

      if (imageFile != null) {
        final uploadResult = await SupabaseStorageHelper(
          _client,
        ).uploadImage(imageFile: imageFile, bucket: 'store-images');
        imageUrl = uploadResult.fold((l) => null, (r) => r);
      }

      await _client.from('stores').insert({
        'user_id': store.userId,
        'store_name': store.storeName,
        'store_type': store.storeType,
        'address': store.storeAddress,
        'profile_url': imageUrl,
      });

      return right("Store created successfully");
    } on PostgrestException catch (e) {
      AppLogger().loggerFailure(
        tag: "UserRemoteDatasource",
        "Supabase error: ${e.message} | code: ${e.code} | details: ${e.details} | hint: ${e.hint}",
      );

      final code = e.code ?? '';

      switch (code) {
        case '23505': // unique violation
          return left(
            ValidationFailure("Toko dengan nama tersebut sudah ada."),
          );

        case '23503': // foreign key violation
          return left(ValidationFailure("Relasi data tidak valid."));

        case '42501': // permission denied / RLS
          return left(ServerFailure("Tidak punya izin untuk menyimpan data."));

        default:
          return left(ServerFailure(e.message));
      }
    } on SocketException {
      return left(NetworkFailure("Pastikan anda terhubung dengan internet."));
    } catch (e, stackTrace) {
      AppLogger().loggerFailure(
        tag: "UserRemoteDatasource",
        "Unexpected error: $e\n$stackTrace",
      );

      return left(UnknownFailure("Terjadi kesalahan tidak terduga."));
    }
  }

  Future<Either<Failure, String>> updateStore(
    StoreModel store,
    File? imageFile,
  ) async {
    try {
      String? imageUrl;

      if (imageFile != null) {
        if (store.profileUrl != null && store.profileUrl!.isNotEmpty) {
          await SupabaseStorageHelper(
            _client,
          ).deleteImage(bucket: 'store-images', imageUrl: store.profileUrl!);
        }

        final uploadResult = await SupabaseStorageHelper(
          _client,
        ).uploadImage(imageFile: imageFile, bucket: 'store-images');
        imageUrl = uploadResult.fold((l) => null, (r) => r);
      }

      final data = {
        'store_name': store.storeName,
        'store_type': store.storeType,
        'address': store.storeAddress,
      };

      if (imageFile != null) {
        data['profile_url'] = imageUrl;
      }

      await _client
          .from('stores')
          .update(data)
          .eq('user_id', store.userId!)
          .eq('id', store.id!);

      return right("Store update successfully");
    } catch (error) {
      return left(FailureHelper.handleException(error));
    }
  }

  Future<Either<Failure, String>> deleteStore(StoreModel store) async {
    try {
      if (store.profileUrl != null && store.profileUrl!.isNotEmpty) {
        await SupabaseStorageHelper(
          _client,
        ).deleteImage(bucket: 'store-images', imageUrl: store.profileUrl!);
      }

      await _client
          .from('stores')
          .delete()
          .eq('user_id', store.userId!)
          .eq('id', store.id!);

      return right("Store deleted successfully");
    } catch (error) {
      return left(FailureHelper.handleException(error));
    }
  }

  Future<Either<Failure, List<StoreModel>>> fetchStores(String id) async {
    try {
      final response = await _client
          .from('stores')
          .select()
          .eq('user_id', id)
          .order('created_at', ascending: false);

      final stores = List<StoreModel>.from(
        response.map((store) => StoreModel.fromJson(store)),
      );

      return right(stores);
    } catch (error) {
      return left(FailureHelper.handleException(error));
    }
  }
}
