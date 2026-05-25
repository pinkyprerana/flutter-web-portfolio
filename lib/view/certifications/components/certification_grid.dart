import 'package:flutter/material.dart';
import 'package:flutter_portfolio/view_model/riverpod/certification_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/styles/app_text_styles.dart';
import '../../../model/certificate_model.dart';
import 'certificates_details.dart';

class CertificateGrid extends ConsumerWidget {
  final int crossAxisCount;
  final double ratio;
  const CertificateGrid({super.key, this.crossAxisCount = 3,  this.ratio=1.3});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final certificationState = ref.watch(certificationNotifierProvider);
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      itemCount: certificateList.length,
      gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount, childAspectRatio: ratio),
      itemBuilder: (context, index) {
        final isHovered = certificationState.hovers[index];
        return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(
                vertical: AppTextStyles.defaultPadding, horizontal: AppTextStyles.defaultPadding,),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(colors: [
                  Colors.pinkAccent,
                  Colors.blue,
                ]),
                boxShadow:  [
                  BoxShadow(
                    color: Colors.pink,
                    offset: const Offset(-2, 0),
                    blurRadius: isHovered ? 20 : 10,
                  ),
                  BoxShadow(
                    color: Colors.blue,
                    offset: const Offset(2, 0),
                    blurRadius: isHovered ? 20 : 10,),
                ]),
            child: CertificateStack(index: index)
        );
      },
    );
  }
}
