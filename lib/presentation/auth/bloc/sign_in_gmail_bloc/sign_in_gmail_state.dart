part of 'sign_in_gmail_bloc.dart';

@freezed
class SignInGmailState with _$SignInGmailState {
  const factory SignInGmailState.initial() = _Initial;
  const factory SignInGmailState.loading() = _Loading;
  const factory SignInGmailState.success(String uuid) = _Success;
  const factory SignInGmailState.failure(String message) = _Failure;
}
