import 'package:get_it/get_it.dart';
import 'package:supabase_test/data/datasources/auth_remote_datasource.dart';
import 'package:supabase_test/data/datasources/product_remote_datasource.dart';
import 'package:supabase_test/data/datasources/store_remote_datasource.dart';
import 'package:supabase_test/data/datasources/user_remote_datasource.dart';
import 'package:supabase_test/presentation/auth/bloc/reset_password_bloc/rese_password_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/sign_in_gmail_bloc/sign_in_gmail_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/sign_out_bloc/sign_out_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/signin_bloc/sign_in_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/signup_bloc/sign_up_bloc.dart';
import 'package:supabase_test/presentation/main/bloc/page_cubit/page_cubit.dart';
import 'package:supabase_test/presentation/products/bloc/product_bloc/product_bloc.dart';
import 'package:supabase_test/presentation/products/bloc/product_category_bloc/product_category_bloc.dart';
import 'package:supabase_test/presentation/products/bloc/product_category_list_bloc/product_category_list_bloc.dart';
import 'package:supabase_test/presentation/products/bloc/product_list_bloc/product_list_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/catagory_store_bloc/catagory_store_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/get_profile/profile_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/store_bloc/store_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/store_list_bloc/store_list_bloc.dart';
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
  sl.registerFactory(() => CatagoryStoreBloc(sl()));
  sl.registerFactory(() => StoreBloc(sl()));
  sl.registerFactory(() => StoreListBloc(sl()));
  sl.registerFactory(() => PageCubit());
  sl.registerFactory(() => ProductBloc(sl()));
  sl.registerFactory(() => ProductListBloc(sl()));
  sl.registerFactory(() => ProductCategoryBloc(sl()));
  sl.registerFactory(() => ProductCategoryListBloc(sl()));

  // Data Source
  sl.registerLazySingleton(() => AuthRemoteDatasource());
  sl.registerLazySingleton(() => UserRemoteDatasource());
  sl.registerLazySingleton(() => StoreRemoteDatasource());
  sl.registerLazySingleton(() => ProductRemoteDatasource());
}
