import 'package:flutter_portfolio/view_model/responsive.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_urls.dart';
import '../../../core/styles/app_colors.dart';
import '../../../core/styles/app_text_styles.dart';

class ConnectButton extends StatelessWidget {
  const ConnectButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  const EdgeInsets.symmetric(vertical: AppTextStyles.defaultPadding),
      child: InkWell(
        onTap: () {
          launchUrl(Uri.parse(AppUrls.whatsapp));
        },
        borderRadius: BorderRadius.circular(AppTextStyles.defaultPadding +10),
        child: Container(
          height: 60,
          width: Responsive.isMobile(context) ? 120 : 150,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTextStyles.defaultPadding),
              gradient: const LinearGradient(colors: [
                AppColors.pink,
                AppColors.blueShade900,
              ]),
            boxShadow:const [
              BoxShadow(color: Colors.blue,offset: Offset(0, -1),blurRadius: AppTextStyles.defaultPadding/4),
              BoxShadow(color: Colors.red,offset: Offset(0, 1),blurRadius: AppTextStyles.defaultPadding/4),
            ]
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const FaIcon(FontAwesomeIcons.whatsapp,color: Colors.greenAccent,size: 15,),
              const SizedBox(width : AppTextStyles.defaultPadding/4),
              Text('Whatsapp',style: AppTextStyles.textStyleDmSansBold.copyWith(
                  color: Colors.white,
                  letterSpacing: 1.2,
                  fontSize: Responsive.isMobile(context) ? 8 : 10
              ),),
            ],
          )
        ),
      ),
    );
  }
}
