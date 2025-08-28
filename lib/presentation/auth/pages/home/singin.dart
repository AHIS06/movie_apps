import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:movie_apps/common/helper/navigation/app_navigation.dart';
import 'package:movie_apps/core/configs/theme/app_color.dart';

class Singinpage extends StatelessWidget {
  const Singinpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.only(top: 100, right: 16, left: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _singintext(),
            const SizedBox(height: 30,),
            _emailField(),
            const SizedBox(height: 20,),
            _passwordField(),
            const SizedBox(height: 60,),
            _singinButton(),
             const SizedBox(height: 20,),
            _singupText(),


          ],
        ),
      ),
    );
  }

  Widget _singintext() {
    return Text(
      'sign in ',
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 24,
      ),
    );
  }

  Widget _emailField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Email',
      ),
    );
  }

   Widget _passwordField() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Password',
      ),
    );
  }

  Widget _singinButton() {
    return ReactiveButton(
      Title: 'Sign In',
      active: AppColors.primary,
      onpPresed: () async {},
      onSuccess:(){},
      onFailure:(error){},
    );
  }

  Widget _singupText() {
    return Text.rich(
     TextSpan(
      children: [
        const TextSpan(
          text: "Don't you have account"
        ),
        TextSpan(
          text:  'sing up',
          style: const TextStyle(
            color: Colors.blue
          ),
          recognizer: TapAndPanGestureRecognizer()..onTap=(){
            AppNavigation.push(context, Widget)
          }
        )
      ]
      )

  }
}