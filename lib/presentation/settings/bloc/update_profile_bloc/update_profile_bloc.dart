import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_test/data/datasources/user_remote_datasource.dart';
import 'package:supabase_test/data/models/response/user_model.dart';

part 'update_profile_event.dart';
part 'update_profile_state.dart';
part 'update_profile_bloc.freezed.dart';

class UpdateProfileBloc extends Bloc<UpdateProfileEvent, UpdateProfileState> {
  final UserRemoteDatasource userRemoteDatasource;

  UpdateProfileBloc({required this.userRemoteDatasource}) : super(_Initial()) {
    on<_UpdateProfile>((event, emit) async {
      emit(_Loading());

      final response = await userRemoteDatasource.updateUser(
        user: event.user,
        imageFile: event.imageFile,
      );

      response.fold(
        (message) => emit(_Failure(message)),
        (message) => emit(_Success(message)),
      );
    });
  }
}
