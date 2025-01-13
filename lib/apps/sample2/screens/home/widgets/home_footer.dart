import 'package:flutter/material.dart';
import 'package:landing_page_samples/apps/sample2/routes.dart';
import '../../../constants/styles.dart';
import 'package:go_router/go_router.dart';
import '../../../constants/colors.dart';

class HomeFooter extends StatelessWidget {
  const HomeFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        children: [
          const Icon(
            Icons.sell,
            size: 64,
            color: AppColors.primary,
          ),
          const SizedBox(height: 40),
          const Text(
            '나의 물건에 새로운 가치를',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            '지금 바로 리셀마켓에서 중고거래를 시작해보세요',
            style: TextStyle(
              fontSize: 18,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 40),
          OutlinedButton.icon(
            onPressed: () => context.go(AppRoutes.join),
            icon: const Icon(Icons.add_business),
            label: const Text('판매 시작하기'),
            style: OutlinedButton.styleFrom(
              padding: AppStyles.buttonPadding,
            ),
          ),
        ],
      ),
    );
  }
}
