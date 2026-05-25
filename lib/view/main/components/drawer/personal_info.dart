import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';

import 'header_info.dart';

class PersonalInfo extends StatelessWidget {
  const PersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppTextStyles.defaultPadding/2,),
        const AreaInfoText(title: 'Contact', text: '00066657602'),
        const AreaInfoText(title: 'Email', text: 'pinkyprerana99@gmail.com'),
        const AreaInfoText(title: 'LinkedIn', text: '@pinky-prerana'),
        const AreaInfoText(title: 'Github', text: '@pinkyprerana'),
        const AreaInfoText(title: 'Exp', text: '4+ Years'),
        const SizedBox(
          height: AppTextStyles.defaultPadding,
        ),
        Text('Skills',style: AppTextStyles.textStyleDmSansMedium.copyWith(color: Colors.white),),
        const SizedBox(
          height: AppTextStyles.defaultPadding,
        ),
      ],
    );
  }
}
