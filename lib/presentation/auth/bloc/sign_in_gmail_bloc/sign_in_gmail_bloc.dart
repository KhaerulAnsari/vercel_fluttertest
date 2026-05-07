
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/auth_remote_datasource.dart';

part 'sign_in_gmail_event.dart';
part 'sign_in_gmail_state.dart';
part 'sign_in_gmail_bloc.freezed.dart';

class SignInGmailBloc extends Bloc<SignInGmailEvent, SignInGmailState> {
  final AuthRemoteDatasource authRemoteDatasource;

  SignInGmailBloc({required this.authRemoteDatasource}) : super(_Initial()) {
    on<_SignInWithGoogle>((event, emit) async {
      emit(_Loading());

      final response =  await authRemoteDatasource.signInWithGoogle();

      response.fold(
        (failure) => emit(_Failure(failure)),
        (success) => emit(_Success(success)),
      );
    });
  }
}
