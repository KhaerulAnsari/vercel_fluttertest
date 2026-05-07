part of 'product_category_bloc.dart';

enum ProductCategoryStatus { initial, loading, success, failure }

@freezed
abstract class ProductCategoryState with _$ProductCategoryState {
  const factory ProductCategoryState({
    @Default(ProductCategoryStatus.initial) ProductCategoryStatus createStatus,
    @Default(ProductCategoryStatus.initial) ProductCategoryStatus updateStatus,
    @Default(ProductCategoryStatus.initial) ProductCategoryStatus deleteStatus,
    String? message,
  }) = _ProductCategoryState;
}
