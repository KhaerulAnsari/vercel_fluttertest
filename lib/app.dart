import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_test/core/constants/routes.dart';
import 'package:supabase_test/injection.dart';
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

class MyApp extends StatelessWidget {
  final signInBloc = sl<SignInBloc>();
  final signUpBloc = sl<SignUpBloc>();
  final resePasswordBloc = sl<ResePasswordBloc>();
  final signInGmailBloc = sl<SignInGmailBloc>();
  final signOutBloc = sl<SignOutBloc>();
  final profileBloc = sl<ProfileBloc>();
  final updateProfileBloc = sl<UpdateProfileBloc>();
  final catagoryShopBloc = sl<CatagoryStoreBloc>();
  final storeBloc = sl<StoreBloc>();
  final storeListBloc = sl<StoreListBloc>();
  final paceCubit = sl<PageCubit>();
  final productBloc = sl<ProductBloc>();
  final productListBloc = sl<ProductListBloc>();
  final productCategoryBloc = sl<ProductCategoryBloc>();
  final productCategoryListBloc = sl<ProductCategoryListBloc>();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => signInBloc),
        BlocProvider(create: (context) => signUpBloc),
        BlocProvider(create: (context) => resePasswordBloc),
        BlocProvider(create: (context) => signInGmailBloc),
        BlocProvider(create: (context) => signOutBloc),
        BlocProvider(create: (context) => profileBloc),
        BlocProvider(create: (context) => updateProfileBloc),
        BlocProvider(create: (context) => catagoryShopBloc),
        BlocProvider(create: (context) => storeBloc),
        BlocProvider(create: (context) => storeListBloc),
        BlocProvider(create: (context) => paceCubit),
        BlocProvider(create: (context) => productBloc),
        BlocProvider(create: (context) => productListBloc),
        BlocProvider(create: (context) => productCategoryBloc),
        BlocProvider(create: (context) => productCategoryListBloc),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'JennaPos',
        initialRoute: user != null
            ? AppRoute.mainScreen
            : AppRoute.signInScreen,
        onGenerateRoute: AppRoute().onGenerateRoute,
        theme: ThemeData(
          scaffoldBackgroundColor: Color(0xFFF6F8F7),
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
      ),
    );
  }
}
