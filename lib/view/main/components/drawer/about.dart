import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_colors.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';
import 'drawer_image.dart';
class About extends StatelessWidget {
  const About({super.key});
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.23,
      child: Container(
        color:  AppColors.bgColor,
        child: Column(
          children: [
            const Spacer(flex: 2,),
            const DrawerImage(),
            const Spacer(),
            Text('Pinky Prerana',style: AppTextStyles.textStyleDmSansMedium.copyWith(color: Colors.white),),
            const SizedBox(height: AppTextStyles.defaultPadding/4,),
            Text('Flutter Developer (4+ Years)\nDouble University Topper',
              textAlign: TextAlign.center,
              style: AppTextStyles.textStyleDmSansRegular.copyWith(
                  color: Colors.grey,
                  fontWeight: FontWeight.w200,
                  height: 1.5
              ),),
            const Spacer(flex: 2,),
          ],
        ),
      ),
    );
  }
}
