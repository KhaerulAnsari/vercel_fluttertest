import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/auth_remote_datasource.dart' show AuthRemoteDatasource;

part 'sign_out_event.dart';
part 'sign_out_state.dart';
part 'sign_out_bloc.freezed.dart';

class SignOutBloc extends Bloc<SignOutEvent, SignOutState> {
  final AuthRemoteDatasource authRemoteDatasource;

  SignOutBloc({required this.authRemoteDatasource}) : super(_Initial()) {
    on<_SignOut>((event, emit) async {
      emit(_Loading());
      // Simulate sign out process
      final response = await authRemoteDatasource.signOut();

      response.fold(
        (failure) => emit(_Failure(failure)),
        (success) => emit(_Success(success)),
      );
    });
  }
}
