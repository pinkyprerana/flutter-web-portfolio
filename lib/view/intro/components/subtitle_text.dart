import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';

class AnimatedSubtitleText extends StatelessWidget {
  final double start;
  final double end;
  final String text;
  final bool gradient;
  const AnimatedSubtitleText(
      {super.key, required this.start, required this.end, required this.text, this.gradient=false,});
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: start, end: end),
      duration: const Duration(milliseconds: 200),
      builder: (context, value, child) {
        return Text(
          text,
          style: AppTextStyles.textStyleDmSansExtraBold.copyWith(
              color: Colors.white,
              shadows: gradient? [
                const Shadow(color: Colors.pink,offset: Offset(0, 2),blurRadius: 10),
                const Shadow(color: Colors.pink,offset: Offset(0, -2),blurRadius: 10),
              ] :[] ,
              height: 0,
              fontSize: value),
        );
      },
    );
  }
}
