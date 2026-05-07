import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/auth_remote_datasource.dart';

part 'rese_password_event.dart';
part 'rese_password_state.dart';
part 'rese_password_bloc.freezed.dart';

class ResePasswordBloc extends Bloc<ResePasswordEvent, ResePasswordState> {
  final AuthRemoteDatasource authRemoteDatasource;
  ResePasswordBloc({required this.authRemoteDatasource}) : super(_Initial()) {
    on<_ResetPassword>((event, emit) async {
      emit(_Loading());

      final response = await authRemoteDatasource.resetPassword(event.email);

      response.fold(
        (failure) => emit(_Failure(failure)),
        (success) => emit(_Success(success)),
      );
    });
  }
}
