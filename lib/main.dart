import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/di/injection.dart';
import 'package:jaanor/jaanor_app.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  final sl = GetIt.instance;
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark.copyWith(
    statusBarColor: AppResourses.appColors.primaryColor,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.dark,
  ));
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await init();
  await sl.allReady();
  var userItemProvider = sl.get<UserItemProvider>();
  List<UserItem> users = await userItemProvider.list();

  runApp(JaanorApp(users: users));
}
