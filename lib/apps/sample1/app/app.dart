import 'package:flutter/material.dart';
import 'package:landing_page_samples/apps/sample1/screens/home/home_screen.dart';

class Sample1App extends StatelessWidget {
  const Sample1App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '리셀마켓',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
