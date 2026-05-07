import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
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
import 'package:supabase_test/presentation/settings/bloc/store_bloc/store_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/store_list_bloc/store_list_bloc.dart';
import 'package:supabase_test/presentation/settings/widgets/card_store.dart';
import 'package:unicons/unicons.dart';

class MyShopScreen extends StatefulWidget {
  const MyShopScreen({super.key});

  @override
  State<MyShopScreen> createState() => _MyShopScreenState();
}

class _MyShopScreenState extends State<MyShopScreen> {
  @override
  void initState() {
    final key = FirebaseAuth.instance.currentUser!.uid;

    context.read<StoreListBloc>().add(StoreListEvent.fetchListStore(key));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final key = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: CustomAppbarWidget(title: 'Daftar Toko'),
      floatingActionButton: BlocBuilder<StoreListBloc, StoreListState>(
        builder: (context, state) {
          return state.maybeWhen(
            success: (data) {
              if (data.length < 5 && data.isNotEmpty) {
                return FloatingActionButton(
                  elevation: 0,
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AppRoute.addShopScreen,
                      arguments: null,
                    );
                  },
                  backgroundColor: AppColor.greenColor,
                  child: Icon(UniconsLine.plus, color: AppColor.whiteColor),
                );
              }

              return SizedBox();
            },

            orElse: () {
              return SizedBox();
            },
          );
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppStyle().defaultMargin),
        child: BlocBuilder<StoreListBloc, StoreListState>(
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) =>
                    CustomShimmerWidgets(child: ShimmerList()),
              ),
              failure: (message) => Center(
                child: ErrorLoadWidget(
                  title: 'Gagal Memuat Data',
                  message:
                      'Terjadi kesalahan saat mengambil data dari server. Mohon periksakoneksi internet Anda dan cobalagi.',
                  button: CustomButtonWidgets(
                    title: 'Coba Lagi',
                    onPressed: () {
                      context.read<StoreListBloc>().add(
                        StoreListEvent.fetchListStore(key),
                      );
                    },
                  ),
                ),
              ),

              success: (data) {
                if (data.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(Assets.icons.noShop.path, height: 250),
                        const SizedBox(height: 30),
                        Text(
                          'Belum Ada Toko',
                          style: AppStyle().blackTextStyle.copyWith(
                            fontSize: 18,
                            fontWeight: AppStyle.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Mulai kelola bisnis Anda dengan\nmenambahkan toko pertama Anda di\nJenaPos sekarang.',
                          style: AppStyle().greyTextStyle,
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 40),

                        CustomButtonWidgets(
                          leftIcon: Icon(
                            UniconsLine.plus_circle,
                            color: AppColor.whiteColor,
                          ),
                          title: 'Tambah Toko Pertama',
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppRoute.addShopScreen,
                              arguments: null,
                            );
                          },
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  itemCount: data.length,
                  separatorBuilder: (context, index) => SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final store = data[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        top: data[index] == data.first ? 16 : 0,
                      ),
                      child: CardStore(
                        store: store,
                        uuid: key,
                        deleteButton: () {
                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (context) {
                              return BlocConsumer<StoreBloc, StoreState>(
                                listener: (context, state) {
                                  if (state.deleteStatus ==
                                      StoreStatus.success) {
                                    Navigator.pop(context);
                                    context.read<StoreListBloc>().add(
                                      StoreListEvent.fetchListStore(key),
                                    );
                                    showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (context) => InfoDialog(
                                        imageUrl:
                                            Assets.icons.icDialogSucccess.path,
                                        title: 'Berhasil!',
                                        subtitle:
                                            state.message ??
                                            'Toko berhasil dihapus',
                                        button: CustomButtonWidgets(
                                          title: 'Kembali',
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  }

                                  if (state.deleteStatus ==
                                      StoreStatus.failure) {
                                    showDialog(
                                      barrierDismissible: false,
                                      context: context,
                                      builder: (context) => InfoDialog(
                                        imageUrl:
                                            Assets.icons.icDialogError.path,
                                        title: 'Terjadi Kesalahan',
                                        subtitle:
                                            state.message ??
                                            'Gagal menghapus toko',
                                        button: CustomButtonWidgets(
                                          bgButtonColor: AppColor.redColor,
                                          title: 'Kembali',
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  }
                                },
                                builder: (context, state) {
                                  return InfoDialog(
                                    imageUrl:
                                        Assets.icons.icDialogInformation.path,
                                    title: 'Hapus Toko',
                                    subtitle:
                                        'Apakah Anda yakin ingin menghapus toko ini?',
                                    button: Row(
                                      children: [
                                        Expanded(
                                          child: CustomButtonWidgets(
                                            bgButtonColor: AppColor.redColor,
                                            isLoading:
                                                state.deleteStatus ==
                                                StoreStatus.loading,
                                            title: 'Hapus',
                                            onPressed:
                                                state.deleteStatus ==
                                                    StoreStatus.loading
                                                ? null
                                                : () {
                                                    context
                                                        .read<StoreBloc>()
                                                        .add(
                                                          StoreEvent.delete(
                                                            store,
                                                          ),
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
                      ),
                    );
                  },
                );
              },

              orElse: () {
                return Text('Satate Normal');
              },
            );
          },
        ),
      ),
    );
  }
}
