import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/screens/home_page.dart';
import 'package:supabase_test/screens/sign_in.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://rncmojhcxvgfgqqdrxwa.supabase.co',
    anonKey: 'sb_publishable_8zvgImDY8SCWCXjErCKZNw_Aiti0Z8O',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: StreamBuilder<AuthState>(
        stream: Supabase.instance.client.auth.onAuthStateChange,
        builder: (context, snapshot) {
          final session = Supabase.instance.client.auth.currentSession;

          if (session != null) {
            return const HomePage();
          } else {
            return const SignInPage();
          }
        },
      ),
    );
  }
}
