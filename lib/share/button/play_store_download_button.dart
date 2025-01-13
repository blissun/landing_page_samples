import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:landing_page_samples/share/util/util.dart';

class PlayStoreDownloadButton extends StatelessWidget {
  const PlayStoreDownloadButton({super.key, required this.androidAppId});
  final String androidAppId;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Util.launchURL(
          'https://play.google.com/store/apps/details?id=$androidAppId'),
      child: SvgPicture.asset(
        'assets/images/ko/playstore_black.svg',
      ),
    );
  }
}
