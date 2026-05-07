import 'package:flutter/material.dart';
import 'package:supabase_test/data/models/response/store_model.dart';
import 'package:supabase_test/data/models/response/user_model.dart';
import 'package:supabase_test/presentation/auth/screen/reset_password_screen.dart';
import 'package:supabase_test/presentation/auth/screen/sign_in_screen.dart';
import 'package:supabase_test/presentation/auth/screen/sign_up_screen.dart';
import 'package:supabase_test/presentation/home/screen/home_screen.dart';
import 'package:supabase_test/presentation/main/screen/main_screen.dart';
import 'package:supabase_test/presentation/settings/screen/add_store_screen.dart';
import 'package:supabase_test/presentation/settings/screen/edit_profile_screen.dart';
import 'package:supabase_test/presentation/settings/screen/myshop_screen.dart';
import 'package:supabase_test/presentation/settings/screen/setting_screen.dart';

class AppRoute {
  static const signInScreen = '/signin-screen';
  static const signUpScreen = '/signup-screen';
  static const mainScreen = '/main-screen';
  static const resetPasswordScreen = '/reset-password-screen';
  static const homeScreen = '/home-screen';
  static const settingScreen = '/setting-screen';
  static const editProfileScreen = '/edit-profile-screen';
  static const myShopScreen = '/myshop-screen';
  static const addShopScreen = '/addshop-screen';

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case signInScreen:
        return MaterialPageRoute(builder: (_) => SignInScreen());
      case signUpScreen:
        return MaterialPageRoute(builder: (_) => SignUpScreen());
      case mainScreen:
        return MaterialPageRoute(builder: (_) => MainScreen());
      case resetPasswordScreen:
        return MaterialPageRoute(builder: (_) => ResetPasswordScreen());
      case homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case settingScreen:
        return MaterialPageRoute(
          builder: (_) {
            return SettingScreen();
          },
        );

      case editProfileScreen:
        final user = settings.arguments as UserModel;

        return MaterialPageRoute(builder: (_) => EditProfileScreen(user: user));

      case myShopScreen:
        return MaterialPageRoute(builder: (_) => MyShopScreen());

      case addShopScreen:
        final args = settings.arguments;

        final store = args != null ? args as StoreModel : null;

        return MaterialPageRoute(builder: (_) => AddStoreScreen(store: store));

      default:
        return _notFoundPage;
    }
  }

  static MaterialPageRoute get _notFoundPage => MaterialPageRoute(
    builder: (context) =>
        const Scaffold(body: Center(child: Text('Page Not Found'))),
  );
}
