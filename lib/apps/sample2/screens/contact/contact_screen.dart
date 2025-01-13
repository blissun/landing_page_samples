import 'package:flutter/material.dart';
import '../../constants/styles.dart';
import '../../constants/colors.dart';
import '../../widgets/common/app_bar.dart';
import '../../widgets/common/responsive_layout.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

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
                '고객센터',
                style: AppStyles.sectionTitle,
              ),
              const SizedBox(height: 30),
              const Text(
                '문의사항이나 불편사항이 있으시다면 언제든 연락주세요',
                style: AppStyles.sectionSubtitle,
              ),
              const SizedBox(height: 40),
              Center(
                child: SizedBox(
                  width: 600,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: '이름',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: '이메일',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        maxLines: 5,
                        decoration: const InputDecoration(
                          labelText: '문의내용',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: AppStyles.buttonPadding,
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('문의하기'),
                      ),
                      const SizedBox(height: 40),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _ContactInfo(
                            icon: Icons.email,
                            title: '이메일',
                            content: 'help@resellmarket.kr',
                          ),
                          _ContactInfo(
                            icon: Icons.phone,
                            title: '고객센터',
                            content: '1544-0000',
                          ),
                          _ContactInfo(
                            icon: Icons.access_time,
                            title: '운영시간',
                            content: '평일 09:00-18:00',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const _ContactInfo({
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 32, color: AppColors.primary),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(content),
      ],
    );
  }
}
