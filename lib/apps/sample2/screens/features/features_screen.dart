import 'package:flutter/material.dart';
import '../../constants/styles.dart';
import '../../constants/colors.dart';
import '../../widgets/common/app_bar.dart';
import '../../widgets/common/responsive_layout.dart';

class FeaturesScreen extends StatelessWidget {
  const FeaturesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: ResponsiveLayout(
        child: Padding(
          padding: AppStyles.sectionPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '리셀마켓 서비스',
                style: AppStyles.sectionTitle,
              ),
              const SizedBox(height: 40),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                children: [
                  FeatureItem(
                    icon: Icons.verified_user,
                    title: '안전거래',
                    description: '에스크로 시스템으로\n안전한 거래를 보장합니다',
                  ),
                  FeatureItem(
                    icon: Icons.price_check,
                    title: '가격비교',
                    description: '실시간 시세를 확인하고\n합리적인 가격에 거래하세요',
                  ),
                  FeatureItem(
                    icon: Icons.fact_check,
                    title: '검증시스템',
                    description: '전문가의 검수를 통해\n제품의 상태를 확인합니다',
                  ),
                  FeatureItem(
                    icon: Icons.local_shipping,
                    title: '편리한 배송',
                    description: '안전하고 빠른 배송으로\n거래를 완료하세요',
                  ),
                  FeatureItem(
                    icon: Icons.forum,
                    title: '커뮤니티',
                    description: '다양한 사용자들과\n정보를 공유하세요',
                  ),
                  FeatureItem(
                    icon: Icons.menu_book,
                    title: '리셀 가이드',
                    description: '초보자도 쉽게 따라할 수 있는\n거래 가이드를 제공합니다',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 48,
              color: AppColors.primary,
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
