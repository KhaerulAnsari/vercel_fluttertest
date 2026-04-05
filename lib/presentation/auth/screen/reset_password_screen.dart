import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test/core/components/custom_appbar_widget.dart';
import 'package:supabase_test/core/components/custom_button_widgets.dart';
import 'package:supabase_test/core/components/custom_text_field.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/presentation/auth/bloc/reset_password_bloc/rese_password_bloc.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: appBar(), body: body());
  }

  CustomAppbarWidget appBar() => CustomAppbarWidget();

  Container body() {
    return Container(
      color: AppColor.whiteColor,
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 32),
            title(),
            SizedBox(height: 12),
            subtitle(),
            SizedBox(height: 32),
            formEmail(),

            SizedBox(height: 40),

            resetPasswordBtn(),
          ],
        ),
      ),
    );
  }

  Text title() {
    return Text(
      'Reset Password',
      style: AppStyle().blackTextStyle.copyWith(
        fontSize: 26,
        fontWeight: AppStyle.bold,
      ),
    );
  }

  Text subtitle() {
    return Text(
      'Masukkan alamat email yang terdaftar pada akun JenaPos Anda dan kami akanmengirimkan tautan untuk mengatur ulangkata sandi Anda.',
      style: AppStyle().greyTextStyle.copyWith(fontSize: 14),
      textAlign: TextAlign.justify,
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

  BlocConsumer<ResePasswordBloc, ResePasswordState> resetPasswordBtn() {
    return BlocConsumer<ResePasswordBloc, ResePasswordState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message), backgroundColor: Colors.green),
            );
            Navigator.pop(context);
          },
          failure: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message), backgroundColor: Colors.red),
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        return CustomButtonWidgets(
          title: 'Reset Password',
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
                }

                context.read<ResePasswordBloc>().add(
                  ResePasswordEvent.resetPassword(emailController.text),
                );
              };
            },
          ),
        );
      },
    );
  }
}
