import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_routes.dart';
import 'package:islami_app_sat_c21/core/app_theme.dart';
import 'package:islami_app_sat_c21/model/hadeth.dart';
import 'package:islami_app_sat_c21/model/sura.dart';
import 'package:islami_app_sat_c21/ui/screens/hadeth_details/hadeth_details_screen.dart';
import 'package:islami_app_sat_c21/ui/screens/home/home_screen.dart';
import 'package:islami_app_sat_c21/ui/screens/splash/splash_screen.dart';
import 'package:islami_app_sat_c21/ui/screens/sura_details_screen/sura_details_screen.dart';
import 'package:islami_app_sat_c21/ui/screens/sura_details_screen1/sura_details_screen1.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splashRouteName,
      routes: {
        AppRoutes.splashRouteName: (context) => SplashScreen(),
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.hadethDetailsRouteName: (context) => HadethDetailsScreen(
          hadeth: ModalRoute.of(context)!.settings.arguments as Hadeth,
        ),
        AppRoutes.suraDetailsRouteName: (context) => SuraDetailsScreen(
          sura: ModalRoute.of(context)!.settings.arguments as Sura,
        ),
        AppRoutes.suraDetails1RouteName: (context) => SuraDetailsScreen1(
          sura: ModalRoute.of(context)!.settings.arguments as Sura,
        ),
      },
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
