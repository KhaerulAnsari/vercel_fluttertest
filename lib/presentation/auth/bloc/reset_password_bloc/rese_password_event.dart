part of 'rese_password_bloc.dart';

@freezed
class ResePasswordEvent with _$ResePasswordEvent {
  const factory ResePasswordEvent.started() = _Started;
  const factory ResePasswordEvent.resetPassword(String email) = _ResetPassword;
}