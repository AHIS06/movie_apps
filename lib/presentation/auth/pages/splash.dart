import 'package:flutter/material.dart';
import 'package:movie_apps/common/helper/navigation/app_navigation.dart';
import 'package:movie_apps/core/configs/assets/app_images.dart';
import 'package:movie_apps/presentation/auth/pages/Bloc/splash_cubit.dart';
import 'package:movie_apps/presentation/auth/pages/Bloc/splash_state.dart';
import 'package:movie_apps/presentation/auth/pages/home/pages/home.dart';
import 'package:movie_apps/presentation/auth/pages/singin.dart';

class Splashpage extends StatelessWidget {
  const Splashpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlockListener<SplashCubit, SplashState>(
        Listener(context, state) {
          if(state is Unauthenticated) {
            AppNavigation.pushReplacement(context, const Singinpage());
          }

          if (state is Authenticated) {
            AppNavigation.pushReplacement(context, const Homepage());
          }
        }
        child:Stack(
        children: [
      Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AppImages.Splashbackground
            )
          )
        ),
      ),
      Container(
        decoration: BoxDecoration(
         gradient: LinearGradient(
          begin: Alignment.center,
          end: Alignment.bottomCenter,
          colors:[
            Colors.black.withOpacity(0.1),
            Colors.black.withOpacity(0.9)
          ] )
        ),
      )

        ],
      ),
    )
    );
  }
}