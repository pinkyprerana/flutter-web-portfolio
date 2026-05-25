import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_colors.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';
import 'package:flutter_portfolio/view_model/riverpod/certification_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../model/certificate_model.dart';

class CertificateStack extends ConsumerWidget {
  const CertificateStack({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onHover: (value) {
        ref.read(certificationNotifierProvider.notifier).onHover(index, value);
      },
      onTap: () {
      },
      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
          padding: const EdgeInsets.all(AppTextStyles.defaultPadding,),
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: AppColors.bgColor),
          duration: const Duration(milliseconds: 500),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  certificateList[index].name,
                  style: AppTextStyles.textStyleDmSansBold.copyWith(
                      color: Colors.white),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppTextStyles.defaultPadding,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(certificateList[index].organization,style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.amber),),
                    Text(certificateList[index].date,style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.grey,fontSize: 12),),
                  ],
                ),
                const SizedBox(height: AppTextStyles.defaultPadding/2,),
                Text.rich(
                  maxLines: 1,
                  TextSpan(
                      text: 'Skills : ',style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.white,),
                      children: [
                        TextSpan(
                          text: certificateList[index].skills,style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.grey,overflow: TextOverflow.ellipsis),)
                      ]
                  ),),
                const SizedBox(height: AppTextStyles.defaultPadding,),
                InkWell(
                  onTap: () {
                    launchUrl(Uri.parse(certificateList[index].credential));
                  },
                  child: Container(
                    height: 40,
                    width: 150,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: const LinearGradient(
                            colors: [
                              AppColors.pink,
                              AppColors.blueShade900,
                            ]
                        ),
                        boxShadow:const [
                          BoxShadow(color: Colors.blue,offset: Offset(0, -1),blurRadius: 5),
                          BoxShadow(color: Colors.red,offset: Offset(0, 1),blurRadius: 5),
                        ]
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Credentials',style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.white,fontSize: 10),),
                        const SizedBox(width: 5,),
                        const Icon(
                          CupertinoIcons.arrow_turn_up_right,color: Colors.white,size: 10,
                        )
                      ],
                    ),
                  ),
                ),

              ],
            ),
          )),
    );
  }
}
