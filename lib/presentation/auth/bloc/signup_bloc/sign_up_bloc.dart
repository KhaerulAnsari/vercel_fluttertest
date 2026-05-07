import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/auth_remote_datasource.dart';
import 'package:supabase_test/data/models/request/auth_request.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';
part 'sign_up_bloc.freezed.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final AuthRemoteDatasource authRemoteDatasource;
  SignUpBloc(this.authRemoteDatasource) : super(_Initial()) {
    on<_Signup>((event, emit) async {
      emit(_Loading());

      final response = await authRemoteDatasource.signUp(event.data);

      response.fold((l) => emit(_Failure(l)), (r) => emit(_Success(r)));
    });
  }
}
