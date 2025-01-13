import 'package:flutter/material.dart';
import '../../constants/styles.dart';
import '../../widgets/common/app_bar.dart';
import '../../widgets/common/responsive_layout.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
                '리셀마켓 소개',
                style: AppStyles.sectionTitle,
              ),
              const SizedBox(height: 30),
              const Text(
                '우리의 비전',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                '중고거래의 새로운 패러다임을 만들어갑니다. 신뢰할 수 있는 거래 플랫폼을 통해 더 나은 소비문화를 만들어갑니다.',
                style: AppStyles.sectionSubtitle,
              ),
              const SizedBox(height: 30),
              const Text(
                '리셀마켓의 시작',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                '2023년 시작된 리셀마켓은 투명하고 안전한 중고거래 문화를 선도하며, 현재 500만 명 이상의 사용자들과 함께 성장하고 있습니다.',
                style: AppStyles.sectionSubtitle,
              ),
              const SizedBox(height: 40),
              Center(
                child: Image.network(
                  'https://images.unsplash.com/photo-1525130413817-d45c1d127c42?ixlib=rb-4.0.3',
                  width: 600,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
