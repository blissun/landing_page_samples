import 'package:flutter/material.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade100,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () {},
                child: const Text('이용약관'),
              ),
              const SizedBox(width: 24),
              TextButton(
                onPressed: () {},
                child: const Text('개인정보처리방침'),
              ),
              const SizedBox(width: 24),
              TextButton(
                onPressed: () {},
                child: const Text('고객센터'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            '© 2025 리셀마켓. All rights reserved.',
            style: TextStyle(
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
