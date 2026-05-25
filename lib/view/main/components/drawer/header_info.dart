import 'package:flutter/material.dart';
import '../../../../core/styles/app_text_styles.dart';

class AreaInfoText extends StatelessWidget {
  const AreaInfoText({super.key, required this.title, required this.text});
  final String title;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  const EdgeInsets.only(bottom: AppTextStyles.defaultPadding/2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.white),),
          Text(text, style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.grey),),
        ],
      ),
    );
  }
}
