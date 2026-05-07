import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/presentation/home/screen/home_screen.dart';
import 'package:supabase_test/presentation/main/bloc/page_cubit/page_cubit.dart';
import 'package:supabase_test/presentation/settings/bloc/get_profile/profile_bloc.dart';
import 'package:supabase_test/presentation/settings/screen/setting_screen.dart';
import 'package:unicons/unicons.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  TabController? tabController;
  int selecTedIndex = 0;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);

    final key = FirebaseAuth.instance.currentUser!.uid;
    context.read<ProfileBloc>().add(ProfileEvent.getProfile(key));
  }

  onItemClick(int index) {
    setState(() {
      selecTedIndex = index;
      tabController!.index = selecTedIndex;
    });
  }

  body(currentIndex) {
    switch (currentIndex) {
      case 0:
        return const HomeScreen();
      case 1:
        return const HomeScreen();
      case 2:
        return const SettingScreen();

      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PageCubit, int>(
      builder: (context, state) {
        return Scaffold(
          body: body(state),

          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.4),
                  offset: const Offset(0, 1),
                  blurRadius: 3.0,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: BottomNavigationBar(
              items: [
                const BottomNavigationBarItem(
                  icon: Icon(UniconsLine.estate),
                  label: 'Beranda',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(UniconsLine.document_info),
                  label: 'Laporan',
                ),

                const BottomNavigationBarItem(
                  icon: Icon(UniconsLine.setting),
                  label: 'Setelan',
                ),
              ],
              unselectedItemColor: AppColor.greyColor,
              selectedItemColor: AppColor.greenColor,
              backgroundColor: AppColor.whiteColor,
              type: BottomNavigationBarType.fixed,
              selectedLabelStyle: AppStyle().whiteTextStyle.copyWith(
                fontSize: 12,
                fontWeight: AppStyle.light,
              ),
              unselectedLabelStyle: AppStyle().whiteTextStyle.copyWith(
                fontSize: 12,
                fontWeight: AppStyle.light,
              ),
              showUnselectedLabels: true,
              currentIndex: state,
              onTap: (value) {
                context.read<PageCubit>().setPage(value);
              },
            ),
          ),
        );
      },
    );
  }
}
