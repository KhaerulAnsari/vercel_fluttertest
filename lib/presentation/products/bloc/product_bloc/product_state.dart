part of 'product_bloc.dart';

enum ProductStatus { initial, loading, success, failure }

@freezed
abstract class ProductState with _$ProductState {
  const factory ProductState({
    @Default(ProductStatus.initial) ProductStatus createStatus,
    @Default(ProductStatus.initial) ProductStatus updateStatus,
    @Default(ProductStatus.initial) ProductStatus deleteStatus,
    String? message,
  }) = _ProductState;
}
