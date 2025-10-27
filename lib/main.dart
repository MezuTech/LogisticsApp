import 'package:aaj_express_app/core/themes/app_theme.dart';
import 'package:aaj_express_app/presentation/pages/home_page.dart';
import 'package:aaj_express_app/presentation/pages/login_page.dart';
import 'package:aaj_express_app/presentation/pages/onboard_page.dart';
import 'package:aaj_express_app/presentation/pages/order_us_page.dart';
import 'package:aaj_express_app/presentation/pages/signup_page.dart';
import 'package:aaj_express_app/presentation/pages/tracking_page.dart';
import 'package:aaj_express_app/presentation/pages/tracking_search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 640),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: AppTheme.darkTheme,
        initialRoute: "/onb",
        routes: {
          "/home": (context) => HomePage(),
          "/track": (context) => TrackingPage(),
          "/tracking-search": (context) => TrackingSearchPage(),
          "/order": (context) => OrderUsPage(),
          "/onb": (context) => OnboardPage(),
          "/login": (context) => LoginPage(),
          "/signup": (context) => SignupPage(),
        },
      ),
    );
  }
}
