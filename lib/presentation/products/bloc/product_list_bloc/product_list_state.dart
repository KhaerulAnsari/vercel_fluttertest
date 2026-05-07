part of 'product_list_bloc.dart';

@freezed
abstract class ProductListState with _$ProductListState {
  const factory ProductListState.initial() = _Initial;
  const factory ProductListState.loading() = _Loading;
  const factory ProductListState.success(List<ProductModel> products) =
      _Success;
  const factory ProductListState.failure(String message) = _Failure;
}
