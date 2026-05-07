part of 'sign_in_gmail_bloc.dart';

@freezed
class SignInGmailEvent with _$SignInGmailEvent {
  const factory SignInGmailEvent.started() = _Started;
  const factory SignInGmailEvent.signInWithGoogle() = _SignInWithGoogle;
}