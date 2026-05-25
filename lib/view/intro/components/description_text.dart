import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';

import '../../../view_model/responsive.dart';

class AnimatedDescriptionText extends StatelessWidget {
  const AnimatedDescriptionText(
      {super.key, required this.start, required this.end});
  final double start;
  final double end;
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: start, end: end),
      duration: const Duration(milliseconds: 200),
      builder: (context, value, child) {
        return Text(
          'Mobile Application Developer with ~4 years of experience specializing in Flutter. Skilled in transforming Figma designs into responsive UIs, integrating REST APIs, WebSockets, and deploying to App Stores. Recognized as a Top Performer and Gold Medalist.',
          maxLines: Responsive.isMobile(context) ? 4 : 3,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.grey, wordSpacing: 2, fontSize: value),
        );
      },
    );
  }
}
