part of 'catagory_store_bloc.dart';

@freezed
class CatagoryStoreState with _$CatagoryStoreState {
  const factory CatagoryStoreState.initial() = _Initial;
  const factory CatagoryStoreState.loading() = _Loading;
  const factory CatagoryStoreState.success(List<CategoryShop> categorys) = _Success;
  const factory CatagoryStoreState.failure(String message) = _Failure;
}
