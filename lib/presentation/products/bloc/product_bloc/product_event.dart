part of 'product_bloc.dart';

@freezed
class ProductEvent with _$ProductEvent {
 const factory ProductEvent.create(ProductModel product, File? imageFile) = _Create;
  const factory ProductEvent.update(ProductModel product, File? imageFile) = _Update;
  const factory ProductEvent.delete(ProductModel product) = _Delete;
  const factory ProductEvent.reset() = _Reset;
}