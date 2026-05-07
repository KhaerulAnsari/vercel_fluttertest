import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test/core/assets/assets.gen.dart';
import 'package:supabase_test/core/components/custom_appbar_widget.dart';
import 'package:supabase_test/core/components/custom_button_widgets.dart';
import 'package:supabase_test/core/components/custom_text_field.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/routes.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/data/models/request/auth_request.dart';
import 'package:supabase_test/presentation/auth/bloc/signup_bloc/sign_up_bloc.dart';
import 'package:supabase_test/presentation/auth/screen/sign_in_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  bool _isVisible = true;
  bool _isVisibleKonfirmPassword = true;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppbarWidget(title: 'Registrasi'),
      body: body(context),
    );
  }

  Container body(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.symmetric(horizontal: 24),
      color: AppColor.whiteColor,
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 30),
              logo(),
              SizedBox(height: 24),
              title(),
              SizedBox(height: 8),
              subtitle(),
              SizedBox(height: 24),
              formName(),
              SizedBox(height: 20),
              formTelephone(),
              SizedBox(height: 20),
              formEmail(),
              SizedBox(height: 20),
              formPassword(),
              const SizedBox(height: 20),
              formKonfirmPassword(),
              const SizedBox(height: 20),
              registerBtn(),
              const SizedBox(height: 20),
              registerWithGoogleBtn(),
              const SizedBox(height: 40),
              readyAccountBtn(context),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Image logo() {
    return Image.asset(Assets.icons.icRegister.path, width: 80, height: 80);
  }

  Text title() {
    return Text(
      'Create Account',
      style: AppStyle().blackTextStyle.copyWith(
        fontSize: 20,
        fontWeight: AppStyle.semiBold,
      ),
    );
  }

  Text subtitle() {
    return Text(
      'Set up your profile to start managing store\ntransactions.',
      style: AppStyle().greyTextStyle.copyWith(fontSize: 14),
      textAlign: TextAlign.center,
    );
  }

  CustomTextField formName() {
    return CustomTextField(
      title: 'Nama',
      hintText: 'Masukkan nama...',
      prefixIcon: Icon(
        Icons.person,
        size: 22,
        color: AppColor.blackColor.withValues(alpha: 0.6),
      ),
      textEditingController: nameController,
      validator: (value) {
        if (value.isEmpty) {
          return 'nama tidak boleh kosong.';
        }
      },
    );
  }

  CustomTextField formTelephone() {
    return CustomTextField(
      textInputType: TextInputType.phone,
      title: 'Nomor Hp',
      hintText: 'Masukkan Nomor Hp...',
      prefixIcon: Icon(
        Icons.call,
        size: 22,
        color: AppColor.blackColor.withValues(alpha: 0.6),
      ),
      textEditingController: phoneController,
      textInputFormatter: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
      validator: (value) {
        if (value.isEmpty) {
          return 'Nomor Hp tidak boleh kosong.';
        }
      },
    );
  }

  CustomTextField formEmail() {
    return CustomTextField(
      enableInteractiveSelection: false,
      title: 'Email',
      hintText: 'Masukkan email...',
      prefixIcon: Icon(
        Icons.email,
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

  CustomTextField formKonfirmPassword() {
    return CustomTextField(
      enableInteractiveSelection: false,
      title: 'Konfirmasi Password',
      hintText: 'Masukkan ulang password...',
      prefixIcon: Icon(
        Icons.lock,
        size: 22,
        color: AppColor.blackColor.withValues(alpha: 0.6),
      ),
      suffixIcon: GestureDetector(
        onTap: () {
          setState(() {
            _isVisibleKonfirmPassword = !_isVisibleKonfirmPassword;
          });
        },
        child: Icon(
          _isVisibleKonfirmPassword ? Icons.visibility : Icons.visibility_off,
          color: AppColor.blackColor.withValues(alpha: 0.6),
          size: 22,
        ),
      ),
      obscureText: _isVisibleKonfirmPassword,
      textEditingController: confirmPasswordController,

      validator: (value) {
        if (value.isEmpty) {
          return 'Konfirmasi password tidak boleh kosong.';
        }
        if (value != passwordController.text) {
          return 'Password tidak sesuai.';
        }
      },
      textInputFormatter: [
        FilteringTextInputFormatter.deny(RegExp(r'\n')),
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ],
    );
  }

  BlocConsumer<SignUpBloc, SignUpState> registerBtn() {
    return BlocConsumer<SignUpBloc, SignUpState>(
      listener: (context, state) {
        state.maybeWhen(
          orElse: () {},
          success: (uuid) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoute.mainScreen,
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
          title: 'Daftar Sekarang',
          isLoading: state.maybeWhen(
            orElse: () {
              return false;
            },
            loading: () {
              return true;
            },
          ),
          onPressed: state.maybeWhen(
            orElse: () {
              return () {
                if (!_formKey.currentState!.validate()) {
                  return;
                } else {
                  final data = AuthRequest(
                    name: nameController.text,
                    phoneNumber: phoneController.text,
                    email: emailController.text,
                    password: passwordController.text,
                  );

                  context.read<SignUpBloc>().add(SignUpEvent.signup(data));
                }
              };
            },
          ),
          rightIcon: Icon(Icons.arrow_right_alt, color: AppColor.whiteColor),
        );
      },
    );
  }

  CustomButtonWidgets registerWithGoogleBtn() {
    return CustomButtonWidgets(
      leftIcon: Image.asset(Assets.icons.icGoogle.path, width: 20, height: 20),
      title: 'Daftar dengan Google',
      onPressed: () {},
      bgButtonColor: AppColor.whiteColor,
      isBorder: true,
      colorBorder: Color(0xFFD1D5DB),
    );
  }

  Row readyAccountBtn(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Sudah mepunyai akun? ', style: AppStyle().greyTextStyle),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => SignInScreen()),
            );
          },
          child: Text(
            'Login',
            style: AppStyle().greenTextStyle.copyWith(
              fontWeight: AppStyle.bold,
            ),
          ),
        ),
      ],
    );
  }
}
