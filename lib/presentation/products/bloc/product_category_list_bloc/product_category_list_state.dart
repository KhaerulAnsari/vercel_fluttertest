part of 'product_category_list_bloc.dart';

@freezed
abstract class ProductCategoryListState with _$ProductCategoryListState {
  const factory ProductCategoryListState.initial() = _Initial;
  const factory ProductCategoryListState.loading() = _Loading;
  const factory ProductCategoryListState.success(
    List<CategoryProductModel> categorys,
  ) = _Success;
  const factory ProductCategoryListState.failure(String message) = _Failure;
}
