import 'package:food_delivery_app/pages/main/CartScreen.dart';
import 'package:food_delivery_app/pages/main/ItemDetailScreen.dart';
import 'package:food_delivery_app/pages/auth/LoginScreen.dart';
import 'package:food_delivery_app/pages/main/HomeScreen.dart';
import 'package:food_delivery_app/pages/main/MainScreen.dart';
import 'package:food_delivery_app/pages/main/ProfileScreen.dart';
import 'package:get/get.dart';

import '../pages/auth/OnboardingScreen.dart';
import '../pages/auth/SignupScreen.dart';
import '../pages/auth/SplashScreen.dart';

var appRoutes = [
GetPage
(
name: '/SplashScreen', page: () => SplashScreen()),
GetPage(name: '/OnboardingScreen', page: () => OnboardingScreen()),
GetPage(name: '/SignupScreen', page: () => SignupScreen()),
GetPage(name: '/LoginScreen', page: () => LoginScreen()),

GetPage(name: '/HomeScreen', page: () => HomeScreen()),
GetPage(name: '/ItemDetailScreen', page: () => ItemDetailScreen()),
GetPage(name: '/CartScreen', page: () => CartScreen()),
GetPage(name: '/ProfileScreen', page: () => ProfileScreen()),


GetPage(name: '/MainScreen', page: ()=>MainScreen())
];
