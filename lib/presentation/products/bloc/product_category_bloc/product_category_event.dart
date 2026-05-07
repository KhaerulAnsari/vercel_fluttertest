part of 'product_category_bloc.dart';

@freezed
class ProductCategoryEvent with _$ProductCategoryEvent {
  const factory ProductCategoryEvent.create(CategoryProductModel category) =
      _Create;
  const factory ProductCategoryEvent.update(CategoryProductModel category) =
      _Update;
  const factory ProductCategoryEvent.delete(CategoryProductModel category) =
      _Delete;
  const factory ProductCategoryEvent.reser() = _Reset;
}
