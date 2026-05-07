part of 'catagory_store_bloc.dart';

@freezed
class CatagoryStoreEvent with _$CatagoryStoreEvent {
  const factory CatagoryStoreEvent.started() = _Started;
  const factory CatagoryStoreEvent.fetchCategoryStore() = _FetchCategoryStore;
}