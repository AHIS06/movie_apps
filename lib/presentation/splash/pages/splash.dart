import 'package:flutter/material.dart';
import 'package:movie_apps/core/configs/assets/app_images.dart';

class Splashpage extends StatelessWidget {
  const Splashpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children: [
      Container(
        decoration: BoxDecoration(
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
    );
  }
}