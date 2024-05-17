import 'package:flutter/material.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/common/app_theme.dart';
import 'package:jaanor/ui/onboard/splash_page.dart';

class JaanorApp extends StatelessWidget {
  const JaanorApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppResourses.appStrings.appName,
      theme: AppTheme(context).buildAppTheme(),
      home: const SplashPage(),
    );
  }
}
