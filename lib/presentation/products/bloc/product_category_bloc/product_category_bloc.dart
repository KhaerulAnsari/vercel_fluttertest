import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/product_remote_datasource.dart';
import 'package:supabase_test/data/models/response/category_product_model.dart';

part 'product_category_event.dart';
part 'product_category_state.dart';
part 'product_category_bloc.freezed.dart';

class ProductCategoryBloc
    extends Bloc<ProductCategoryEvent, ProductCategoryState> {
  final ProductRemoteDatasource productRemoteDatasource;

  ProductCategoryBloc(this.productRemoteDatasource)
    : super(ProductCategoryState()) {
    on<ProductCategoryEvent>((event, emit) async {
      await event.when(
        create: (category) async {
          emit(state.copyWith(createStatus: ProductCategoryStatus.loading));

          final response = await productRemoteDatasource.createCategoryProduct(
            category,
          );

          response.fold(
            (error) => emit(
              state.copyWith(
                createStatus: ProductCategoryStatus.failure,
                message: error.message,
              ),
            ),
            (success) => emit(
              state.copyWith(
                createStatus: ProductCategoryStatus.success,
                message: success,
              ),
            ),
          );
        },
        update: (category) async {
          emit(state.copyWith(updateStatus: ProductCategoryStatus.loading));

          final response = await productRemoteDatasource.updateCategoryProduct(
            category,
          );

          response.fold(
            (error) => emit(
              state.copyWith(
                updateStatus: ProductCategoryStatus.failure,
                message: error.message,
              ),
            ),
            (success) => emit(
              state.copyWith(
                updateStatus: ProductCategoryStatus.success,
                message: success,
              ),
            ),
          );
        },
        delete: (category) async {
          emit(state.copyWith(deleteStatus: ProductCategoryStatus.loading));

          final response = await productRemoteDatasource.deleteCategoryProduct(
            category,
          );

          response.fold(
            (error) => emit(
              state.copyWith(
                deleteStatus: ProductCategoryStatus.failure,
                message: error.message,
              ),
            ),
            (success) => emit(
              state.copyWith(
                deleteStatus: ProductCategoryStatus.success,
                message: success,
              ),
            ),
          );
        },
        reser: () async {
          emit(ProductCategoryState());
        },
      );
    });
  }
}
