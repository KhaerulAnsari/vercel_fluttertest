part of 'store_list_bloc.dart';

@freezed
class StoreListState with _$StoreListState {
  const factory StoreListState.initial() = _Initial;
  const factory StoreListState.loading() = _Loading;
  const factory StoreListState.success(List<StoreModel> stores) = _Success;
  const factory StoreListState.failure(String message) = _Failure;
}
