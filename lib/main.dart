import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:landing_page_samples/firebase_options.dart';
import 'package:landing_page_samples/apps/sample1/app/app.dart';
import 'package:landing_page_samples/apps/sample2/app.dart';
import 'package:landing_page_samples/apps/sample3/main.dart';
import 'package:landing_page_samples/apps/sample4/main.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(_getApp());
}

Widget _getApp() {
  switch (2) {
    case 1:
      return const Sample1App();
    case 2:
      return const Sample2App();
    case 3:
      return const Sample3App();
    case 4:
      return const Sample4App();
    default:
      return const Sample1App();
  }
}
