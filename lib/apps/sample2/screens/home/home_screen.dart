import 'package:flutter/material.dart';
import '../../widgets/common/app_bar.dart';
import '../../widgets/common/responsive_layout.dart';
import 'widgets/home_header.dart';
import 'widgets/home_content.dart';
import 'widgets/home_footer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: const ResponsiveLayout(
        child: Column(
          children: [
            HomeHeader(),
            HomeContent(),
            HomeFooter(),
          ],
        ),
      ),
    );
  }
}
