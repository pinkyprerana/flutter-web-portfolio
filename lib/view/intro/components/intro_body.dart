import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../view_model/responsive.dart';
import 'animated_texts_componenets.dart';
import 'combine_subtitle.dart';
import 'description_text.dart';
import 'download_button.dart';
import 'headline_text.dart';

class IntroBody extends StatelessWidget {
  const IntroBody({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);

    // 1. Pack the vertical text stack into a single widget variable to keep layout clean
    final mainTextContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!Responsive.isDesktop(context))
          SizedBox(height: size.height * 0.04),

        // ✨ FIXED: Replaced Row + hardcoded fractional width with a clean Center layout
        if (!Responsive.isDesktop(context))
          Center(
            child: AnimatedImageContainer(
              width: Responsive.isLargeMobile(context) ? 120 : 150,
              height: Responsive.isLargeMobile(context) ? 160 : 200,
            ),
          ),

        if (!Responsive.isDesktop(context))
          SizedBox(height: size.height * 0.04),

        const Responsive(
            desktop: MyPortfolioText(start: 40, end: 50),
            largeMobile: MyPortfolioText(start: 40, end: 35),
            mobile: MyPortfolioText(start: 35, end: 30),
            tablet: MyPortfolioText(start: 50, end: 40)),

        if (kIsWeb && Responsive.isLargeMobile(context))
          const SizedBox(height: AppTextStyles.defaultPadding),

        const CombineSubtitleText(),
        const SizedBox(height: AppTextStyles.defaultPadding / 2),

        const Responsive(
          desktop: AnimatedDescriptionText(start: 14, end: 15),
          largeMobile: AnimatedDescriptionText(start: 14, end: 12),
          mobile: AnimatedDescriptionText(start: 14, end: 12),
          tablet: AnimatedDescriptionText(start: 17, end: 14),
        ),

        const SizedBox(height: AppTextStyles.defaultPadding * 2),
        const DownloadButton(),
        const SizedBox(height: AppTextStyles.defaultPadding * 2),
      ],
    );

    // 2. Deliver completely distinct structural frameworks depending on screen size
    if (Responsive.isDesktop(context)) {
      return Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: mainTextContent,
            ),
          ),
          const Spacer(),
          const AnimatedImageContainer(), // Side profile image for desktop viewports
          const Spacer(),
        ],
      );
    } else {
      // 📱 Mobile/Tablet view: Pure vertical scrolling with safe edge margins
      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppTextStyles.defaultPadding),
        child: mainTextContent,
      );
    }
  }
}