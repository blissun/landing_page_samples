import 'package:flutter/material.dart';
import 'package:landing_page_samples/share/button/buttons.dart';

class DownloadButtons extends StatelessWidget {
  const DownloadButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppStoreDownloadButton(
            appleAppId: '123456789',
          ),
          SizedBox(width: 20),
          PlayStoreDownloadButton(
            androidAppId: 'com.example.app',
          ),
        ],
      ),
    );
  }
}
