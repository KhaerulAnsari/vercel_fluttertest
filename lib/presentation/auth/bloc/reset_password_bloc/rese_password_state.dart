part of 'rese_password_bloc.dart';

@freezed
class ResePasswordState with _$ResePasswordState {
  const factory ResePasswordState.initial() = _Initial;
  const factory ResePasswordState.loading() = _Loading;
  const factory ResePasswordState.success(String message) = _Success;
  const factory ResePasswordState.failure(String message) = _Failure;
}
