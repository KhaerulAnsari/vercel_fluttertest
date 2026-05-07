part of 'store_bloc.dart';

enum StoreStatus { initial, loading, success, failure }

@freezed
abstract class StoreState with _$StoreState {
  const factory StoreState({
    @Default(StoreStatus.initial) StoreStatus createStatus,
    @Default(StoreStatus.initial) StoreStatus updateStatus,
    @Default(StoreStatus.initial) StoreStatus deleteStatus,
    String? message,
  }) = _StoreState;
}