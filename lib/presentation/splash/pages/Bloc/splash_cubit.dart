import 'dart:math';

import 'package:movie_apps/presentation/splash/pages/Bloc/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(DisplaySplash());

  void appStarted() async{
    // Simulate an authentication check
    await Future.delayed(const Duration(seconds: 2));
    emit(
      Authenticated()
    );

  }


}