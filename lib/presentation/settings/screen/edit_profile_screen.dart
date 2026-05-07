import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_test/core/assets/assets.gen.dart';
import 'package:supabase_test/core/components/custom_appbar_widget.dart';
import 'package:supabase_test/core/components/custom_button_widgets.dart';
import 'package:supabase_test/core/components/custom_text_field.dart';
import 'package:supabase_test/core/components/info_dialog.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/data/models/response/user_model.dart';
import 'package:supabase_test/presentation/settings/bloc/get_profile/profile_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/update_profile_bloc/update_profile_bloc.dart';
import 'package:unicons/unicons.dart';

class EditProfileScreen extends StatefulWidget {
  final UserModel user;
  const EditProfileScreen({super.key, required this.user});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  File? selectedImage;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(title: 'Edit Profile'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24),
              color: AppColor.whiteColor,
              child: Column(
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: double.maxFinite,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColor.greyColor.withValues(alpha: 0.3),
                            image:
                                selectedImage != null ||
                                    widget.user.profilePicture.isNotEmpty
                                ? DecorationImage(
                                    image: selectedImage != null
                                        ? FileImage(selectedImage!)
                                        : NetworkImage(
                                            widget.user.profilePicture,
                                          ),

                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: selectedImage != null
                              ? null
                              : widget.user.profilePicture.isNotEmpty
                              ? null
                              : Center(
                                  child: Text(
                                    widget.user.name[0].toUpperCase(),
                                    style: AppStyle().whiteColor.copyWith(
                                      fontSize: 18,
                                      fontWeight: AppStyle.semiBold,
                                    ),
                                  ),
                                ),
                        ),

                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {
                              pickImage();
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 3,
                                  color: AppColor.whiteColor,
                                ),
                                shape: BoxShape.circle,
                                color: Color(0xFF42A586),
                              ),
                              child: Icon(
                                UniconsLine.camera_plus,
                                color: AppColor.whiteColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // GestureDetector(
                  //   onTap: () {
                  //     pickImage();
                  //   },
                  //   child: CircleAvatar(
                  //     radius: 50,
                  //     backgroundColor: AppColor.greenColor.withValues(
                  //       alpha: 0.8,
                  //     ),
                  //     backgroundImage: selectedImage != null
                  //         ? FileImage(selectedImage!)
                  //         : widget.user.profilePicture.isNotEmpty
                  //         ? NetworkImage(widget.user.profilePicture)
                  //         : null,
                  //     child: widget.user.profilePicture.isNotEmpty
                  //         ? null
                  //         : Text(
                  //             widget.user.name[0].toUpperCase(),
                  //             style: AppStyle().whiteColor.copyWith(
                  //               fontSize: 18,
                  //               fontWeight: AppStyle.semiBold,
                  //             ),
                  //           ),
                  //   ),
                  // ),
                  SizedBox(height: 16),
                  Text(
                    widget.user.name,
                    style: AppStyle().blackTextStyle.copyWith(
                      fontSize: 18,
                      fontWeight: AppStyle.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Edit Item
            Container(
              margin: EdgeInsets.all(24),
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColor.whiteColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                spacing: 16,
                children: [
                  CustomTextField(
                    prefixIcon: Icon(
                      UniconsLine.user,
                      color: AppColor.greyColor,
                    ),
                    title: 'Nama',
                    textEditingController: nameController
                      ..text = widget.user.name,
                  ),

                  CustomTextField(
                    prefixIcon: Icon(
                      UniconsLine.envelope,
                      color: AppColor.greyColor,
                    ),
                    title: 'Email',
                    textEditingController: emailController
                      ..text = widget.user.email,
                    enabled: false,
                  ),

                  CustomTextField(
                    prefixIcon: Icon(
                      UniconsLine.phone,
                      color: AppColor.greyColor,
                    ),
                    title: 'Phone',
                    textEditingController: phoneController
                      ..text = widget.user.phone,
                  ),

                  SizedBox(height: 18),

                  BlocConsumer<UpdateProfileBloc, UpdateProfileState>(
                    listener: (context, state) {
                      state.maybeWhen(
                        orElse: () {},
                        success: (message) {
                          Navigator.pop(context);
                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (context) => InfoDialog(
                              imageUrl: Assets.icons.icDialogSucccess.path,
                              title: 'Berhasil',
                              subtitle: message,
                              button: CustomButtonWidgets(
                                title: 'Kembali',
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          );

                          context.read<ProfileBloc>().add(
                            ProfileEvent.getProfile(widget.user.key),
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
                      return CustomButtonWidgets(
                        leftIcon: Icon(
                          UniconsLine.save,
                          color: AppColor.whiteColor,
                        ),
                        isLoading: state.maybeWhen(
                          orElse: () => false,
                          loading: () => true,
                        ),
                        title: 'Simpan Perubahan',
                        onPressed: () {
                          final isNameChanged =
                              nameController.text != widget.user.name;
                          final isPhoneChanged =
                              phoneController.text != widget.user.phone;
                          final isImageChanged = selectedImage != null;

                          final isChanged =
                              isNameChanged || isPhoneChanged || isImageChanged;

                          if (!isChanged) {
                            showDialog(
                              barrierDismissible: false,
                              context: context,
                              builder: (context) => InfoDialog(
                                imageUrl: Assets.icons.icDialogInformation.path,
                                title: 'Terjadi Kesalahan',
                                subtitle:
                                    'Anda belum melakukan perubahan apapun',
                                button: CustomButtonWidgets(
                                  bgButtonColor: AppColor.redColor,
                                  title: 'Kembali',
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                            );
                            return;
                          }

                          final user = UserModel(
                            key: widget.user.key,
                            name: nameController.text,
                            phone: phoneController.text,
                            email: emailController.text,
                            profilePicture: widget.user.profilePicture,
                          );

                          context.read<UpdateProfileBloc>().add(
                            UpdateProfileEvent.updateProfile(
                              user: user,
                              imageFile: selectedImage,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
