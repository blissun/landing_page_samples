import 'package:flutter/material.dart';
import 'package:landing_page_samples/apps/sample1/screens/home/widgets/download_buttons.dart';
import 'package:landing_page_samples/apps/sample1/screens/home/widgets/footer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d',
              width: double.infinity,
              height: 600,
              fit: BoxFit.cover,
            ),
            const DownloadButtons(),
            Image.network(
              'https://images.unsplash.com/photo-1556742111-a301076d9d18',
              width: double.infinity,
              height: 600,
              fit: BoxFit.cover,
            ),
            Image.network(
              'https://images.unsplash.com/photo-1470309864661-68328b2cd0a5?q=80&w=2340&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              width: double.infinity,
              height: 600,
              fit: BoxFit.cover,
            ),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
