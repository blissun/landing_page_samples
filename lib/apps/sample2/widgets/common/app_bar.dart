import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../routes.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final String currentPath = GoRouterState.of(context).path ?? '';

    return AppBar(
      title: InkWell(
          onTap: () => context.go(AppRoutes.home), child: const Text('리셀마켓')),
      actions: [
        TextButton(
          onPressed: currentPath == AppRoutes.about
              ? null
              : () => context.go(AppRoutes.about),
          child: const Text('서비스 소개'),
        ),
        TextButton(
          onPressed: currentPath == AppRoutes.features
              ? null
              : () => context.go(AppRoutes.features),
          child: const Text('카테고리'),
        ),
        TextButton(
          onPressed: currentPath == AppRoutes.contact
              ? null
              : () => context.go(AppRoutes.contact),
          child: const Text('고객센터'),
        ),
        ElevatedButton(
          onPressed: currentPath == AppRoutes.join
              ? null
              : () => context.go(AppRoutes.join),
          child: const Text('판매하기'),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
