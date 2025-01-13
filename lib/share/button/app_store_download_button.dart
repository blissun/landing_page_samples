import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:landing_page_samples/share/util/util.dart';

class AppStoreDownloadButton extends StatelessWidget {
  const AppStoreDownloadButton({super.key, required this.appleAppId});
  final String appleAppId;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          Util.launchURL('https://apps.apple.com/kr/app/id/$appleAppId'),
      child: SvgPicture.asset(
        'assets/images/ko/appstore_black.svg',
      ),
    );
  }
}
