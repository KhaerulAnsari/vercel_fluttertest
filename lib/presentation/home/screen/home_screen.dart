import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:supabase_test/core/assets/assets.gen.dart';
import 'package:supabase_test/core/components/custom_button_widgets.dart';
import 'package:supabase_test/core/components/custom_shimmer_widgets.dart';
import 'package:supabase_test/core/components/error_load_widget.dart';
import 'package:supabase_test/core/components/shimmer_list.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/data/models/response/store_model.dart';
import 'package:supabase_test/presentation/home/widgets/card_store.dart';
import 'package:supabase_test/presentation/settings/bloc/store_list_bloc/store_list_bloc.dart';
import 'package:unicons/unicons.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final key = FirebaseAuth.instance.currentUser?.uid;
  @override
  void initState() {
    context.read<StoreListBloc>().add(StoreListEvent.fetchListStore(key!));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: AppColor.whiteColor,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, Selamat Datang!,',
                  style: AppStyle().greyTextStyle.copyWith(fontSize: 14),
                ),
                Text(
                  'Toko Saya',
                  style: AppStyle().blackTextStyle.copyWith(
                    fontSize: 20,
                    fontWeight: AppStyle.bold,
                  ),
                ),
              ],
            ),

            Icon(UniconsLine.bell),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppStyle().defaultMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selamat datang kembali,',
              style: AppStyle().greyTextStyle.copyWith(fontSize: 14),
            ),
            SizedBox(height: 5),
            Text(
              'Kelola Toko Anda ',
              style: AppStyle().blackTextStyle.copyWith(
                fontSize: 20,
                fontWeight: AppStyle.bold,
              ),
            ),

            BlocBuilder<StoreListBloc, StoreListState>(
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
                          final key = FirebaseAuth.instance.currentUser!.uid;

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
                            SvgPicture.asset(
                              Assets.icons.noShop.path,
                              height: 250,
                            ),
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
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        StoreModel store = data[index];

                        return CardStore(store: store);
                      },
                    );
                  },

                  orElse: () {
                    return Center(
                      child: ErrorLoadWidget(
                        title: 'Gagal Memuat Data',
                        message:
                            'Terjadi kesalahan saat mengambil data dari server. Mohon periksakoneksi internet Anda dan cobalagi.',
                        button: CustomButtonWidgets(
                          title: 'Coba Lagi',
                          onPressed: () {
                            context.read<StoreListBloc>().add(
                              StoreListEvent.fetchListStore(key!),
                            );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
