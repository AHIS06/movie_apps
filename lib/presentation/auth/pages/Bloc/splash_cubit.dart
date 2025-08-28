// ignore: depend_on_referenced_packages
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movie_apps/presentation/auth/pages/Bloc/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(DisplaySplash());

  void appStarted() async{
    // Simulate an authentication check
    await Future.delayed(const Duration(seconds: 2));
    emit(
      Unauthenticated()
    );

  }


}