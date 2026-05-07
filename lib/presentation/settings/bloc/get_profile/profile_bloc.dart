import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/user_remote_datasource.dart';
import 'package:supabase_test/data/models/response/user_model.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final UserRemoteDatasource userRemoteDatasource;

  ProfileBloc({required this.userRemoteDatasource}) : super(_Initial()) {
    on<_GetProfile>((event, emit) async {

      emit(_Loading());

      final response = await userRemoteDatasource.getUser(event.uuid);
      
      response.fold(
        (message) => emit(_Failure(message)),
        (user) => emit(_Success(user)),
      );
    });
  }
}
