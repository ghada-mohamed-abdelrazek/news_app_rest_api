import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app_iti/features/detail/detail_screen.dart';
import 'package:new_app_iti/features/home_Screen/home_screen.dart';
import 'package:new_app_iti/features/result_screens/result_view.dart';
import 'package:new_app_iti/features/search/search_screen.dart';
import 'package:new_app_iti/features/splash/splash_screen.dart';

import 'features/HomeNav/home_nav.dart';
import 'features/home_Screen/home_cuibit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        // home: SplashScreen(),
        // home: Splash(),
        // home: SearchScreen(),
        // home:ResultScreen(),
        // home: DetailScreen(),
        home: BottomNavBar(),
      ),
    );
  }
}

