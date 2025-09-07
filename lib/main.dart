import 'package:blood_care/blocs/auth/auth_bloc.dart';
import 'package:blood_care/screens/donate_blood_screen.dart';
import 'package:blood_care/screens/donor_list_screen.dart';
import 'package:blood_care/screens/home_screen.dart';
import 'package:blood_care/screens/login_screen.dart';
import 'package:blood_care/screens/register_page.dart';
import 'package:blood_care/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'blocs/donate/donate_bloc.dart';
import 'blocs/donor/donor_bloc.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Firebase.apps.isEmpty) {
    print('Firebase  initialized...........');
    if (kIsWeb) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } else {
      await Firebase.initializeApp();
    }
  } else {
    print('Firebase already initialized');
  }
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DonorBloc()),
        BlocProvider(create: (_) => AuthBloc()),
        BlocProvider(create: (_) => DonateBloc(),)
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blood Donor App',
      theme: ThemeData.dark().copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      ),
      initialRoute: '/',
      routes: {
        //'/': (_) => HomeScreen(),
        '/': (_) => SplashScreen(),
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
        '/register': (_) => const RegisterScreen(),
        '/find-donor': (_) => const DonorListScreen(),
        '/donate' :(_)=> const DonateBloodScreen()
      },
    );
  }
}
