part of 'store_list_bloc.dart';

@freezed
 abstract class StoreListEvent with _$StoreListEvent {
  const factory StoreListEvent.fetchListStore(String id) = _FetchListStore;
}