import 'package:flutter/material.dart';
import 'package:landing_page_samples/share/button/app_store_download_button.dart';
import 'package:landing_page_samples/share/button/play_store_download_button.dart';

void main() {
  runApp(const Sample3App());
}

class Sample3App extends StatelessWidget {
  const Sample3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Download Landing Page',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const Sample3HomePage(),
    );
  }
}

class Sample3HomePage extends StatelessWidget {
  const Sample3HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section with App Preview
            Container(
              height: 600,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.indigo.shade400,
                    Colors.indigo.shade900,
                  ],
                ),
              ),
              child: Stack(
                children: [
                  // Background Pattern
                  Positioned.fill(
                    child: Opacity(
                      opacity: 0.1,
                      child: GridPaper(
                        interval: 60,
                        divisions: 1,
                        subdivisions: 1,
                      ),
                    ),
                  ),
                  // Content
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Left side - Text and Download Buttons
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Your App Name',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'Download our app and experience\nthe future of mobile technology',
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 40),
                            SizedBox(
                              height: 60,
                              child: Row(
                                children: [
                                  // App Store Button
                                  AppStoreDownloadButton(
                                    appleAppId: 'your.app.id',
                                  ),
                                  // Google Play Button
                                  PlayStoreDownloadButton(
                                    androidAppId: 'your.app.id',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        // Right side - Phone Mockup
                        Container(
                          width: 300,
                          height: 600,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(40),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          margin: const EdgeInsets.all(20),
                          padding: const EdgeInsets.all(10),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Container(
                              color: Colors.grey[200],
                              child: const Center(
                                child: Text('App Screenshot'),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Features Section
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
              child: Column(
                children: [
                  const Text(
                    'Why Choose Our App?',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 60),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildFeatureCard(
                        Icons.speed,
                        'Lightning Fast',
                        'Experience blazing fast performance',
                      ),
                      _buildFeatureCard(
                        Icons.security,
                        'Secure',
                        'Your data is safe with us',
                      ),
                      _buildFeatureCard(
                        Icons.favorite,
                        'User Friendly',
                        'Intuitive and easy to use',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Download Section
            Container(
              padding: const EdgeInsets.symmetric(vertical: 60),
              color: Colors.grey[100],
              child: Column(
                children: [
                  const Text(
                    'Download Now',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Available on iOS and Android',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 120,
                    child: Flex(
                      mainAxisAlignment: MainAxisAlignment.center,
                      direction: Axis.horizontal,
                      children: [
                        Flexible(
                          flex: 1,
                          child: AppStoreDownloadButton(
                            appleAppId: 'your.app.id',
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: PlayStoreDownloadButton(
                            androidAppId: 'your.app.id',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String title, String description) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            Icon(icon, size: 50, color: Colors.indigo),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
