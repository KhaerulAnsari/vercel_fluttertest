import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test/core/assets/assets.gen.dart';
import 'package:supabase_test/core/components/custom_appbar_widget.dart';
import 'package:supabase_test/core/components/custom_button_widgets.dart';
import 'package:supabase_test/core/components/custom_shimmer_widgets.dart';
import 'package:supabase_test/core/components/error_load_widget.dart';
import 'package:supabase_test/core/components/info_dialog.dart';
import 'package:supabase_test/core/components/shimmer_list.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/routes.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/presentation/auth/bloc/sign_out_bloc/sign_out_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/get_profile/profile_bloc.dart';
import 'package:supabase_test/presentation/settings/widgets/managemen_shop_menu.dart';
import 'package:unicons/unicons.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  initState() {
    super.initState();

    // final key = FirebaseAuth.instance.currentUser!.uid;
    // context.read<ProfileBloc>().add(ProfileEvent.getProfile(key));

    // if (widget.uuid != null) {
    //   context.read<ProfileBloc>().add(ProfileEvent.getProfile(widget.uuid!));
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: appBar(), body: body());
  }

  CustomAppbarWidget appBar() =>
      CustomAppbarWidget(isLeading: false, title: 'Pengaturan');

  SingleChildScrollView body() {
    final key = FirebaseAuth.instance.currentUser!.uid;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          profile(key),

          // Manajement
          Text(
            'Manajemen Toko',
            style: AppStyle().greyTextStyle.copyWith(fontWeight: AppStyle.bold),
          ),
          management(),

          // Cecurity And Account
          Text(
            'Akun & Keamanan',
            style: AppStyle().greyTextStyle.copyWith(fontWeight: AppStyle.bold),
          ),
          cecurityAndAccount(),
        ],
      ),
    );
  }

  BlocBuilder<ProfileBloc, ProfileState> profile(String key) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () {
            return Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: ErrorLoadWidget(
                heightIcon: 100,
                padding: 10,
                sizeTitle: 16,
                title: 'Gagal memuat informasi profil',
                message: 'Terjadi kendala saat mengambil data anda',
                button: CustomButtonWidgets(
                  onPressed: () {
                    context.read<ProfileBloc>().add(
                      ProfileEvent.getProfile(key),
                    );
                  },
                  title: 'Coba Lagi',
                  leftIcon: Icon(UniconsLine.redo, color: AppColor.whiteColor),
                  width: 180,
                ),
              ),
            );
          },
          success: (user) {
            return Container(
              margin: EdgeInsets.only(top: 16, bottom: 32),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColor.whiteColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                spacing: 12,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColor.greyColor.withValues(alpha: 0.3),
                    backgroundImage: user.profilePicture.isNotEmpty
                        ? NetworkImage(user.profilePicture)
                        : null,
                    child: user.profilePicture.isNotEmpty
                        ? null
                        : Text(
                            user.name[0].toUpperCase(),
                            style: AppStyle().whiteColor.copyWith(
                              fontSize: 16,
                              fontWeight: AppStyle.semiBold,
                            ),
                          ),
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.name,
                          style: AppStyle().blackTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: AppStyle.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        Text(
                          user.email,
                          style: AppStyle().greyTextStyle.copyWith(
                            fontSize: 14,
                            fontWeight: AppStyle.light,
                          ),
                        ),
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoute.editProfileScreen,
                        arguments: user,
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFF6F8F7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Edit',
                        style: AppStyle().greenTextStyle.copyWith(
                          fontWeight: AppStyle.semiBold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },

          loading: () {
            return CustomShimmerWidgets(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: ShimmerList(),
              ),
            );
          },

          failure: (message) {
            return Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 20),
              child: ErrorLoadWidget(
                heightIcon: 90,
                padding: 10,
                sizeTitle: 16,
                title: 'Gagal memuat informasi profil',
                message: 'Terjadi kendala koneksi saat mengambil data anda',
                button: CustomButtonWidgets(
                  onPressed: () {
                    context.read<ProfileBloc>().add(
                      ProfileEvent.getProfile(key),
                    );
                  },
                  title: 'Coba Lagi',
                  leftIcon: Icon(UniconsLine.redo, color: AppColor.whiteColor),
                  width: 180,
                ),
              ),
            );
          },
        );
      },
    );
  }

  Container management() {
    return Container(
      margin: EdgeInsets.only(top: 16, bottom: 32),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 18,
        children: [
          SettingsMenu(
            onTap: () {
              Navigator.pushNamed(context, AppRoute.myShopScreen);
            },
            imageAsset: Assets.icons.icSettingShop.path,
            title: 'Daftar Toko',
            subtitle: '2 Toko Sedang di Kelola',
          ),
          SettingsMenu(
            onTap: () {},
            imageAsset: Assets.icons.icSettingPrinter.path,
            title: 'Pengaturan Printer',
            subtitle: 'Epson L3110 Terhubung',
          ),
          SettingsMenu(
            onTap: () {},
            imageAsset: Assets.icons.icSettingManagement.path,
            title: 'Pengaturan Manajemen',
            subtitle: 'Manajemen Toko dan Produk',
          ),
        ],
      ),
    );
  }

  Container cecurityAndAccount() {
    return Container(
      margin: EdgeInsets.only(top: 16, bottom: 32),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 18,
        children: [
          SettingsMenu(
            onTap: () {},
            imageAsset: Assets.icons.icSettingLock.path,
            title: 'Ubah Password',
          ),
          SettingsMenu(
            onTap: () {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return BlocConsumer<SignOutBloc, SignOutState>(
                    listener: (context, state) {
                      state.maybeWhen(
                        orElse: () {},
                        success: (message) {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoute.signInScreen,
                            (Route<dynamic> route) => false,
                          );
                        },
                        failure: (message) =>
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(message),
                                backgroundColor: Colors.red,
                              ),
                            ),
                      );
                    },
                    builder: (context, state) {
                      return InfoDialog(
                        imageUrl: Assets.icons.icDialogInformation.path,
                        title: 'Konfirmasi Keluar',
                        subtitle:
                            'Apakah Anda yakin ingin keluar dari akun ini?',
                        button: Row(
                          children: [
                            Expanded(
                              child: CustomButtonWidgets(
                                bgButtonColor: AppColor.redColor,
                                isLoading: state.maybeWhen(
                                  orElse: () {
                                    return false;
                                  },
                                  loading: () {
                                    return true;
                                  },
                                ),
                                title: 'Keluar',
                                onPressed: () {
                                  state.maybeWhen(
                                    orElse: () {
                                      context.read<SignOutBloc>().add(
                                        SignOutEvent.signOut(),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: CustomButtonWidgets(
                                title: 'Batal',
                                bgButtonColor: AppColor.greyColor,
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
            imageAsset: Assets.icons.icSettingLogout.path,
            title: 'Keluar',
          ),
        ],
      ),
    );
  }
}
