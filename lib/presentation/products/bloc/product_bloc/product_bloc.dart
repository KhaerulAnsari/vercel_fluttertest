import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/product_remote_datasource.dart';
import 'package:supabase_test/data/models/response/product_model.dart';

part 'product_event.dart';
part 'product_state.dart';
part 'product_bloc.freezed.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRemoteDatasource productRemoteDatasource;

  ProductBloc(this.productRemoteDatasource) : super(ProductState()) {
    on<ProductEvent>((event, emit) async {
      await event.when(
        create: (product, imageFile) async {
          emit(state.copyWith(createStatus: ProductStatus.loading));

          final response = await productRemoteDatasource.createProduct(
            product,
            imageFile,
          );

          response.fold(
            (error) => emit(
              state.copyWith(
                createStatus: ProductStatus.failure,
                message: error.message,
              ),
            ),
            (message) => emit(
              state.copyWith(
                createStatus: ProductStatus.success,
                message: message,
              ),
            ),
          );
        },
        update: (product, imageFile) async {
          emit(state.copyWith(updateStatus: ProductStatus.loading));

          final response = await productRemoteDatasource.updateProduct(
            product,
            imageFile,
          );

          response.fold(
            (error) => emit(
              state.copyWith(
                updateStatus: ProductStatus.failure,
                message: error.message,
              ),
            ),
            (message) => emit(
              state.copyWith(
                updateStatus: ProductStatus.success,
                message: message,
              ),
            ),
          );
        },
        delete: (product) async {
          emit(state.copyWith(deleteStatus: ProductStatus.loading));

          final response = await productRemoteDatasource.deleteProduct(product);

          response.fold(
            (error) => emit(
              state.copyWith(
                deleteStatus: ProductStatus.failure,
                message: error.message,
              ),
            ),
            (message) => emit(
              state.copyWith(
                deleteStatus: ProductStatus.success,
                message: message,
              ),
            ),
          );
        },
        reset: () async {
          emit(ProductState());
        },
      );
    });
  }
}
