import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';
import 'package:flutter_svg/svg.dart';

class KnowledgeText extends StatelessWidget {
  const KnowledgeText({super.key, required this.knowledge});
  final String knowledge;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTextStyles.defaultPadding/2),
      child: Row(
        children: [
          SvgPicture.asset('assets/icons/check.svg'),
          const SizedBox(width: AppTextStyles.defaultPadding/2,),
          Text(knowledge, style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.grey),),
        ],
      ),
    );
  }
}

