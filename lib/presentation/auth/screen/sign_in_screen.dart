import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test/core/assets/assets.gen.dart';
import 'package:supabase_test/core/components/custom_button_widgets.dart';
import 'package:supabase_test/core/components/custom_text_field.dart';
import 'package:supabase_test/core/components/info_dialog.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/routes.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/data/models/request/auth_request.dart';
import 'package:supabase_test/presentation/auth/bloc/sign_in_gmail_bloc/sign_in_gmail_bloc.dart';
import 'package:supabase_test/presentation/auth/bloc/signin_bloc/sign_in_bloc.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool _isVisible = true;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(resizeToAvoidBottomInset: false, body: body(context));
  }

  Center body(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 28),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColor.whiteColor,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              logo(),
              SizedBox(height: 24),
              title(),
              SizedBox(height: 8),
              subtitle(),
              SizedBox(height: 24),
              formEmail(),
              SizedBox(height: 20),
              formPassword(),
              const SizedBox(height: 16),
              forgotPasswordBtn(),
              const SizedBox(height: 20),
              loginBtn(),
              const SizedBox(height: 20),
              loginGoogleBtn(),
              const SizedBox(height: 40),
              registerBtn(context),
            ],
          ),
        ),
      ),
    );
  }

  Image logo() => Image.asset(Assets.icons.icLogin.path, width: 64, height: 64);

  Text title() {
    return Text(
      'Welcome Back',
      style: AppStyle().blackTextStyle.copyWith(
        fontSize: 20,
        fontWeight: AppStyle.semiBold,
      ),
    );
  }

  Text subtitle() {
    return Text(
      'Please enter your credentials to access \nthe register.',
      style: AppStyle().greyTextStyle.copyWith(fontSize: 14),
      textAlign: TextAlign.center,
    );
  }

  CustomTextField formEmail() {
    return CustomTextField(
      enableInteractiveSelection: false,
      title: 'Email',
      hintText: 'Masukkan email...',
      prefixIcon: Icon(
        Icons.person,
        size: 22,
        color: AppColor.blackColor.withValues(alpha: 0.6),
      ),
      textEditingController: emailController,
      textInputFormatter: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
      validator: (value) {
        if (value.isEmpty) {
          return 'Email tidak boleh kosong.';
        }

        if (!EmailValidator.validate(value)) {
          return 'Format email tidak di dukung.';
        }
      },
    );
  }

  CustomTextField formPassword() {
    return CustomTextField(
      enableInteractiveSelection: false,
      title: 'Password',
      hintText: 'Masukkan password...',
      prefixIcon: Icon(
        Icons.lock,
        size: 22,
        color: AppColor.blackColor.withValues(alpha: 0.6),
      ),
      suffixIcon: GestureDetector(
        onTap: () {
          setState(() {
            _isVisible = !_isVisible;
          });
        },
        child: Icon(
          _isVisible ? Icons.visibility : Icons.visibility_off,
          color: AppColor.blackColor.withValues(alpha: 0.6),
          size: 22,
        ),
      ),
      obscureText: _isVisible,
      textEditingController: passwordController,

      validator: (value) {
        if (value.isEmpty) {
          return 'Password tidak boleh kosong.';
        }
      },
      textInputFormatter: [
        FilteringTextInputFormatter.deny(RegExp(r'\n')),
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ],
    );
  }

  Align forgotPasswordBtn() {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, AppRoute.resetPasswordScreen);
        },
        child: Text(
          'Reset Password?',
          style: AppStyle().normalTextStyle.copyWith(
            color: AppColor.greenColor,
          ),
        ),
      ),
    );
  }

  BlocConsumer<SignInBloc, SignInState> loginBtn() {
    return BlocConsumer<SignInBloc, SignInState>(
      listener: (context, state) {
        state.maybeWhen(
          orElse: () {},
          success: (uuid) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoute.mainScreen,
              // arguments: uuid,
              (Route<dynamic> route) => false,
            );
          },
          failure: (message) {
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) => InfoDialog(
                imageUrl: Assets.icons.icDialogError.path,
                title: 'Terjadi Kesalahan',
                subtitle: message,
                button: CustomButtonWidgets(
                  bgButtonColor: AppColor.redColor,
                  title: 'Kembali',
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            );
          },
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        return CustomButtonWidgets(
          title: 'Login',
          isLoading: isLoading,
          onPressed: isLoading
              ? null
              : () {
                  if (!_formKey.currentState!.validate()) {
                    return;
                  } else {
                    final data = AuthRequest(
                      email: emailController.text.trim(),
                      password: passwordController.text.trim(),
                    );

                    context.read<SignInBloc>().add(SignInEvent.signin(data));
                  }
                },
          rightIcon: Icon(Icons.arrow_right_alt, color: AppColor.whiteColor),
        );
      },
    );
  }

  BlocConsumer<SignInGmailBloc, SignInGmailState> loginGoogleBtn() {
    return BlocConsumer<SignInGmailBloc, SignInGmailState>(
      listener: (context, state) {
        state.maybeWhen(
          orElse: () {},
          success: (uuid) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoute.homeScreen,
              (Route<dynamic> route) => false,
            );
          },
          failure: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message), backgroundColor: Colors.red),
            );
          },
        );
      },
      builder: (context, state) {
        return CustomButtonWidgets(
          leftIcon: Image.asset(
            Assets.icons.icGoogle.path,
            width: 20,
            height: 20,
          ),
          colorLoading: AppColor.greenColor,
          isLoading: state.maybeWhen(
            orElse: () {
              return false;
            },
            loading: () {
              return true;
            },
          ),
          title: 'Login dengan Google',
          onPressed: () {
            state.maybeWhen(
              orElse: () {
                context.read<SignInGmailBloc>().add(
                  SignInGmailEvent.signInWithGoogle(),
                );
              },
              loading: () {},
            );
          },
          bgButtonColor: AppColor.whiteColor,
          isBorder: true,
          colorBorder: Color(0xFFD1D5DB),
        );
      },
    );
  }

  Row registerBtn(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Belum memiliki akun? ', style: AppStyle().greyTextStyle),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, AppRoute.signUpScreen);
          },
          child: Text(
            'Register',
            style: AppStyle().greenTextStyle.copyWith(
              fontWeight: AppStyle.bold,
            ),
          ),
        ),
      ],
    );
  }
}
