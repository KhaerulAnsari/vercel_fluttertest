import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/app.dart';
import 'package:supabase_test/firebase_options.dart';
import 'package:supabase_test/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  // Firebase initialization
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Supabase initialization
  await Supabase.initialize(
    url: 'https://rncmojhcxvgfgqqdrxwa.supabase.co',
    anonKey: 'sb_publishable_8zvgImDY8SCWCXjErCKZNw_Aiti0Z8O',
    authOptions: const FlutterAuthClientOptions(
      authFlowType: AuthFlowType.pkce,
    ),
  );

  runApp( MyApp());
}

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @overridex
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

//   @override
//   void initState() {
//     super.initState();

//     Supabase.instance.client.auth.onAuthStateChange.listen((data) {
//       final event = data.event;

//       if (event == AuthChangeEvent.passwordRecovery) {
//         navigatorKey.currentState?.push(
//           MaterialPageRoute(builder: (_) => const ResetPassword()),
//         );
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(create: (context) => SignInBloc(AuthRemoteDatasource())),
//         BlocProvider(create: (context) => SignUpBloc(AuthRemoteDatasource())),
//       ],
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         title: 'JennaPos',
//         navigatorKey: navigatorKey,
//         theme: ThemeData(
//           scaffoldBackgroundColor: Color(0xFFF6F8F7),
//           useMaterial3: true,
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//           textTheme: GoogleFonts.poppinsTextTheme(),
//         ),
//         home: SignInScreen(),
//         // home: StreamBuilder<AuthState>(
//         //   stream: Supabase.instance.client.auth.onAuthStateChange,
//         //   builder: (context, snapshot) {
//         //     final session = Supabase.instance.client.auth.currentSession;

//         //     if (session != null) {
//         //       return const HomePage();
//         //     } else {
//         //       return const SignInPage();
//         //     }
//         //   },
//         // ),
//       ),
//     );
//   }
// }
