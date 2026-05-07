import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/auth_remote_datasource.dart';
import 'package:supabase_test/data/models/request/auth_request.dart';

part 'sign_in_event.dart';
part 'sign_in_state.dart';
part 'sign_in_bloc.freezed.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final AuthRemoteDatasource authRemoteDatasource;

  SignInBloc(this.authRemoteDatasource) : super(_Initial()) {
    on<_Signin>((event, emit) async {
      emit(_Loading());

      final response = await authRemoteDatasource.signIn(event.data);

      response.fold((l) => emit(_Failure(l)), (r) => emit(_Success(r)));
    });
  }
}
