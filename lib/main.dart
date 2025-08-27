import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:movie_apps/core/configs/theme/app_theme.dart';
import 'package:movie_apps/presentation/splash/pages/Bloc/splash_cubit.dart';
import 'package:movie_apps/presentation/splash/pages/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent
      )
    );
    return BlocProvider(
      create: (context) => SplashCubit()..appStarted(),
      child: MaterialApp(
    
      debugShowCheckedModeBanner: false,
       theme: AppTheme.lightTheme,
      home: const Splashpage()
    ),
    );
  }
} 





