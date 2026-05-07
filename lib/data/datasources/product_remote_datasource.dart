import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/core/constants/failure.dart';
import 'package:supabase_test/core/constants/failure_helper.dart';
import 'package:supabase_test/core/constants/logger.dart';
import 'package:supabase_test/core/constants/supabase_storage_helper.dart';
import 'package:supabase_test/data/models/response/category_product_model.dart';
import 'package:supabase_test/data/models/response/product_model.dart';

class ProductRemoteDatasource {
  final _client = Supabase.instance.client;

  Future<Either<Failure, String>> createCategoryProduct(
    CategoryProductModel category,
  ) async {
    try {
      await _client.from('product-category').insert({
        "store_id": category.storeId,
        "type": category.type,
      });

      return right("Category product created successfully");
    } catch (e, stackTrace) {
      AppLogger().loggerFailure(
        tag: "UserRemoteDatasource",
        "Unexpected error: $e\n$stackTrace",
      );

      return left(FailureHelper.handleException(e));
    }
  }

  Future<Either<Failure, String>> updateCategoryProduct(
    CategoryProductModel category,
  ) async {
    try {
      await _client
          .from('product-category')
          .update({"type": category.type})
          .eq("store_id", category.storeId!)
          .eq("id", category.id!);

      return right("Category product created successfully");
    } catch (e, stackTrace) {
      AppLogger().loggerFailure(
        tag: "UserRemoteDatasource",
        "Unexpected error: $e\n$stackTrace",
      );

      return left(FailureHelper.handleException(e));
    }
  }

  Future<Either<Failure, String>> deleteCategoryProduct(
    CategoryProductModel category,
  ) async {
    try {
      await _client
          .from('product-category')
          .delete()
          .eq("store_id", category.storeId!)
          .eq("id", category.id!);

      return right("Category product created successfully");
    } catch (e, stackTrace) {
      AppLogger().loggerFailure(
        tag: "UserRemoteDatasource",
        "Unexpected error: $e\n$stackTrace",
      );

      return left(FailureHelper.handleException(e));
    }
  }

  Future<Either<Failure, List<CategoryProductModel>>> fetchCategoryproduct(
    String storeId,
  ) async {
    try {
      final response = await _client
          .from('product-category')
          .select()
          .eq('store_id', storeId)
          .order('created_at', ascending: false);

      final categorys = List<CategoryProductModel>.from(
        response.map((e) => CategoryProductModel.fromJson(e)),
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

  Future<Either<Failure, String>> createProduct(
    ProductModel product,
    File? imageFile,
  ) async {
    try {
      String? imageUrl;

      if (imageFile != null) {
        final uploadResult = await SupabaseStorageHelper(
          _client,
        ).uploadImage(imageFile: imageFile, bucket: 'product-images');
        imageUrl = uploadResult.fold((l) => null, (r) => r);
      }

      await _client.from('products').insert({
        'store_id': product.storeId,
        'product_name': product.productName,
        'title': product.title,
        'product_type': product.productType,
        'profile_url': imageUrl,
        'price': product.price,
        'stock': product.stock,
      });

      return right("Product created successfully");
    } catch (e, stackTrace) {
      AppLogger().loggerFailure(
        tag: "UserRemoteDatasource",
        "Unexpected error: $e\n$stackTrace",
      );

      return left(FailureHelper.handleException(e));
    }
  }

  Future<Either<Failure, String>> updateProduct(
    ProductModel product,
    File? imageFile,
  ) async {
    try {
      String? imageUrl;

      if (imageFile != null) {
        if (product.profileUrl != null && product.profileUrl!.isNotEmpty) {
          await SupabaseStorageHelper(_client).deleteImage(
            bucket: 'product-images',
            imageUrl: product.profileUrl!,
          );
        }

        final uploadResult = await SupabaseStorageHelper(
          _client,
        ).uploadImage(imageFile: imageFile, bucket: 'product-images');
        imageUrl = uploadResult.fold((l) => null, (r) => r);
      }

      final data = {
        'product_name': product.productName,
        'title': product.title,
        'product_type': product.productType,
        'price': product.price,
        'stock': product.stock,
      };

      if (imageFile != null) {
        data['profile_url'] = imageUrl;
      }

      await _client
          .from('products')
          .update(data)
          .eq('store_id', product.storeId!)
          .eq('id', product.id!);

      return right("Product update successfully");
    } catch (error) {
      return left(FailureHelper.handleException(error));
    }
  }

  Future<Either<Failure, String>> deleteProduct(ProductModel product) async {
    try {
      if (product.profileUrl != null && product.profileUrl!.isNotEmpty) {
        await SupabaseStorageHelper(
          _client,
        ).deleteImage(bucket: 'product-images', imageUrl: product.profileUrl!);
      }

      await _client
          .from('products')
          .delete()
          .eq('store_id', product.storeId!)
          .eq('id', product.id!);

      return right("Product deleted successfully");
    } catch (error) {
      return left(FailureHelper.handleException(error));
    }
  }

  Future<Either<Failure, List<ProductModel>>> fetchProducts(
    String storeId,
  ) async {
    try {
      final response = await _client
          .from('products')
          .select()
          .eq('store_id', storeId)
          .order('created_at', ascending: false);

      final products = List<ProductModel>.from(
        response.map((store) => ProductModel.fromJson(store)),
      );

      return right(products);
    } catch (error) {
      return left(FailureHelper.handleException(error));
    }
  }
}
