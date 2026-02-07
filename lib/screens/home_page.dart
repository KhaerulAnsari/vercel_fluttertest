import 'package:flutter/material.dart';
import 'package:supabase_test/screens/notes_page.dart';
import 'package:supabase_test/screens/notes_page_image.dart';
import 'package:supabase_test/screens/sign_in.dart';
import 'package:supabase_test/service/supabase_auth_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = SupabaseAuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Welcome"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.signOut();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const SignInPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: IconButton(
        icon: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NotesPageImage()),
          );
        },
      ),
    );
  }
}
