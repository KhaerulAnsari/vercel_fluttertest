import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_test/core/constants/routes.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/presentation/auth/bloc/sign_out_bloc/sign_out_bloc.dart';
import 'package:supabase_test/presentation/settings/screen/setting_screen.dart';
import 'package:unicons/unicons.dart';

class HomeScreen extends StatefulWidget {
  final String? uuid;
  const HomeScreen({super.key, this.uuid});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Home Screen',
              style: AppStyle().blackTextStyle.copyWith(
                fontSize: 18,
                fontWeight: AppStyle.semiBold,
              ),
            ),

            Text('Tidak ada uuid'),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SettingScreen(uuid: widget.uuid ?? ''),
                  ),
                );
              },
              child: Text('Settings'),
            ),

            BlocListener<SignOutBloc, SignOutState>(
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
              child: IconButton(
                onPressed: () {
                  context.read<SignOutBloc>().add(SignOutEvent.signOut());
                },
                icon: Icon(Icons.logout),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
