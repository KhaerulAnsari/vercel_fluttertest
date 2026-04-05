import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test/data/models/response/user_model.dart';
import 'package:supabase_test/injection.dart';
import 'package:supabase_test/presentation/auth/screen/reset_password_screen.dart';
import 'package:supabase_test/presentation/auth/screen/sign_in_screen.dart';
import 'package:supabase_test/presentation/auth/screen/sign_up_screen.dart';
import 'package:supabase_test/presentation/home/screen/home_screen.dart';
import 'package:supabase_test/presentation/settings/bloc/get_profile/profile_bloc.dart';
import 'package:supabase_test/presentation/settings/screen/edit_profile_screen.dart';
import 'package:supabase_test/presentation/settings/screen/setting_screen.dart';

class AppRoute {
  static const signInScreen = '/signin-screen';
  static const signUpScreen = '/signup-screen';
  static const resetPasswordScreen = '/reset-password-screen';
  static const homeScreen = '/home-screen';
  static const settingScreen = '/setting-screen';
  static const editProfileScreen = '/edit-profile-screen';

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case signInScreen:
        return MaterialPageRoute(builder: (_) => SignInScreen());
      case signUpScreen:
        return MaterialPageRoute(builder: (_) => SignUpScreen());
      case resetPasswordScreen:
        return MaterialPageRoute(builder: (_) => ResetPasswordScreen());
      case homeScreen:
        return MaterialPageRoute(
          builder: (_) => HomeScreen(uuid: settings.arguments.toString()),
        );
      case settingScreen:
        return MaterialPageRoute(
          builder: (_) {
            final uuid = settings.arguments.toString();
            return BlocProvider(
              create: (context) =>
                  sl<ProfileBloc>()..add(ProfileEvent.getProfile(uuid)),
              child: SettingScreen(uuid: uuid),
            );
          },
        );

      case editProfileScreen:
        final user = settings.arguments as UserModel;

        return MaterialPageRoute(builder: (_) => EditProfileScreen(user: user,));

      default:
        return _notFoundPage;
    }
  }

  static MaterialPageRoute get _notFoundPage => MaterialPageRoute(
    builder: (context) =>
        const Scaffold(body: Center(child: Text('Page Not Found'))),
  );
}
