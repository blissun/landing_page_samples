import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:landing_page_samples/apps/sample2/routes.dart';
import 'package:landing_page_samples/share/button/app_store_download_button.dart';
import 'package:landing_page_samples/share/button/play_store_download_button.dart';
import '../../../constants/colors.dart';
import '../../../constants/styles.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryLight,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Icon(
            Icons.storefront,
            size: 80,
            color: AppColors.primary,
          ),
          const SizedBox(height: 40),
          const Text(
            '중고거래의 새로운 기준',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            '믿을 수 있는 중고거래, 리셀마켓에서 시작하세요',
            style: TextStyle(
              fontSize: 24,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () => context.go(AppRoutes.features),
                icon: const Icon(Icons.shopping_bag),
                label: const Text('상품 둘러보기'),
                style: ElevatedButton.styleFrom(
                  padding: AppStyles.buttonPadding,
                ),
              ),
              const SizedBox(width: 16),
              OutlinedButton.icon(
                onPressed: () => context.go(AppRoutes.join),
                icon: const Icon(Icons.sell),
                label: const Text('판매 시작하기'),
                style: OutlinedButton.styleFrom(
                  padding: AppStyles.buttonPadding,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20,
            children: [
              AppStoreDownloadButton(
                appleAppId: '123456789',
              ),
              PlayStoreDownloadButton(
                androidAppId: 'com.example.app',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
