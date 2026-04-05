import 'package:get_it/get_it.dart';
import 'package:supabase_test/data/datasources/auth_remote_datasource.dart';
import 'package:supabase_test/data/datasources/user_remote_datasource.dart';
import 'package:supabase_test/presentation/auth/bloc/reset_password_bloc/rese_password_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/sign_in_gmail_bloc/sign_in_gmail_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/sign_out_bloc/sign_out_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/signin_bloc/sign_in_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/signup_bloc/sign_up_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/get_profile/profile_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/update_profile_bloc/update_profile_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => SignInBloc(sl()));
  sl.registerFactory(() => SignUpBloc(sl()));
  sl.registerFactory(() => ResePasswordBloc(authRemoteDatasource: sl()));
  sl.registerFactory(() => SignInGmailBloc(authRemoteDatasource: sl()));
  sl.registerFactory(() => SignOutBloc(authRemoteDatasource: sl()));
  sl.registerFactory(() => ProfileBloc(userRemoteDatasource: sl()));
  sl.registerFactory(() => UpdateProfileBloc(userRemoteDatasource: sl()));

  // Data Source
  sl.registerLazySingleton(() => AuthRemoteDatasource());
  sl.registerLazySingleton(() => UserRemoteDatasource());
}