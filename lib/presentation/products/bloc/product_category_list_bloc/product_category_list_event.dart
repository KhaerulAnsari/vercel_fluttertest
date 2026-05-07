part of 'product_category_list_bloc.dart';

@freezed
abstract class ProductCategoryListEvent with _$ProductCategoryListEvent {
  const factory ProductCategoryListEvent.fetchProductCategory(String storeId) = _FetchProductCategory;
}