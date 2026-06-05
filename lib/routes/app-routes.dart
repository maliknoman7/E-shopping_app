import 'package:ecommerce_shopping_app/screens/admin-panelScreen.dart';
import 'package:ecommerce_shopping_app/screens/forgetPassward-screen.dart';
import 'package:ecommerce_shopping_app/screens/loginScreen.dart';
import 'package:ecommerce_shopping_app/screens/part3Screens/HomeScreens.dart';
import 'package:ecommerce_shopping_app/screens/resetPassward.dart';
import 'package:ecommerce_shopping_app/screens/resetPasswardscreen.dart';
import 'package:ecommerce_shopping_app/screens/signUp-screen.dart';
import 'package:ecommerce_shopping_app/splashScreens/onBoardingScreen.dart';
import 'package:ecommerce_shopping_app/splashScreens/spalshScreen3.dart';
import 'package:ecommerce_shopping_app/splashScreens/splash1.dart';
import 'package:ecommerce_shopping_app/splashScreens/splashScreen4.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';


// Define unique route path constants to prevent typos across your application
class AppRoutes {
  static const String login = '/login';
  static const String signUp = '/signup';
  static const String forgetPassword = '/forget-password';
  static const String dashboard = '/dashboard';
  static const String splashScreen = '/splash';
  static const String onboarding = '/onboarding';
  static const String splash3 = '/splash3';
  static const String resetPassword = '/reset-password';
  static const String resetPasswardScreen = '/reset-passward-screen';
  static const String homeScreen='/home';
  static const String adminPanel='/adminpanel';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash3, // The app will boot directly into the Splash Screen
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
       GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const ResponsiveOnboardingScreen(),
      ),
       GoRoute(
        path: AppRoutes.splash3,
        builder: (context, state) => const Screen4(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
       GoRoute(
        path: AppRoutes.forgetPassword,
        builder: (context, state) => const CreateNewPasswordScreen(),
      ),
      //for homescreen route
       GoRoute(
      path:AppRoutes.homeScreen,
      builder:(context,state)=>const HomeScreen(),
     ),

     GoRoute(
      path:AppRoutes.splashScreen,
      builder:(context,state)=>const WelcomeScreen(),
     ),
     //dont forget passward  this is route
       GoRoute(
      path:AppRoutes.resetPasswardScreen,
      builder:(context,state)=>const ResetPasswordScreen(),
     ),
     // Inside routes/app-routes.dart route array tree configurations
GoRoute(
  path: AppRoutes.resetPassword,
  //otp send screen route
  builder: (context, state) => const ForgetPasswordScreen(),
),

GoRoute(
        path: AppRoutes.adminPanel,
        builder: (context, state) => const AdminPanelScreen(),
      ),
      /* Un-comment and add your dashboard route when it's ready
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (context, state) => const DashboardScreen(),
      ),
      */
    ],
    // Optional: Add global error page handling for broken deep links
    errorBuilder: (context, state) => const Scaffold(
      body: Center(child: Text('Route navigation error! Page not found.')),
    ),
  );
});