import 'package:flutter/material.dart';
import 'package:flutter_portfolio/view/projects/components/title_text.dart';
import '../../core/styles/app_text_styles.dart';
import '../../view_model/responsive.dart';
import 'components/certification_grid.dart';

class Certifications extends StatelessWidget {
  const Certifications({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(Responsive.isLargeMobile(context))const SizedBox(
            height: AppTextStyles.defaultPadding,
          ),
          const TitleText(prefix: 'Certifications & ', title: 'License'),
          const SizedBox(
            height: AppTextStyles.defaultPadding,
          ),
          Expanded(
              child: Responsive(
                  desktop: const CertificateGrid(crossAxisCount: 3,ratio: 1.5,),
                  extraLargeScreen: const CertificateGrid(crossAxisCount: 4,ratio: 1.6),
                  largeMobile: const CertificateGrid(crossAxisCount: 1,ratio: 1.8),
                  mobile: const CertificateGrid(crossAxisCount: 1,ratio: 1.4),
                  tablet: const CertificateGrid(ratio: 1.7,crossAxisCount: 2,)))
        ],
      ),
    );
  }
}










