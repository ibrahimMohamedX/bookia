import 'package:bookia/features/auth/presentation/cubit/auth_cubit_cubit.dart';
import 'package:bookia/features/auth/presentation/screens/congrats/congrats_screen.dart';
import 'package:bookia/features/auth/presentation/screens/forgot_password/forgotpassword_screen.dart';
import 'package:bookia/features/auth/presentation/screens/login/login_screen.dart';
import 'package:bookia/features/auth/presentation/screens/reset_password/reset_password_screen.dart';
import 'package:bookia/features/auth/presentation/screens/otp/otp_screen.dart';
import 'package:bookia/features/auth/presentation/screens/register/register_screen.dart';
import 'package:bookia/features/splash/splash_screen.dart';
import 'package:bookia/features/welcome/welcome_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class Routes {
  // sreen names
  static const splashScreen = '/';
  static const welcomeScreen = '/welcomescreen';
  static const loginScreen = '/loginscreen';
  static const registerScreen = '/registerScreen';
  static const forgotpasswordScreen = '/forgotpasswordScreen';
  static const newPasswordScreen = '/newPasswordScreen';
  static const otpScreen = '/otpScreen';
  static const congratsScreen = '/congratsScreen';

  // routes
  static final routes = GoRouter(
    routes: [
      GoRoute(path: splashScreen, builder: (context, state) => SplashScreen()),

      GoRoute(
        path: welcomeScreen,
        builder: (context, state) => WelcomeScreen(),
      ),

      GoRoute(
        path: loginScreen,
        builder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubitCubit(),
              child: LoginScreen(),
            ),
      ),

      GoRoute(
        path: registerScreen,
        builder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubitCubit(),
              child: RegisterScreen(),
            ),
      ),

      GoRoute(
        path: forgotpasswordScreen,
        builder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubitCubit(),
              child: ForgotpasswordScreen(),
            ),
      ),

      GoRoute(
        path: newPasswordScreen,
        builder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubitCubit(),
              child: ResetPasswordScreen(),
            ),
      ),

      GoRoute(
        path: otpScreen,
        builder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubitCubit(),
              child: OtpScreen(),
            ),
      ),

      GoRoute(
        path: congratsScreen,
        builder: (context, state) => CongratsScreen(),
      ),
    ],
  );
}
