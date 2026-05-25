import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';
import 'package:flutter_portfolio/view/projects/components/project_link.dart';

import '../../../model/project_model.dart';
import '../../../view_model/responsive.dart';

class ProjectDetail extends StatelessWidget {
  final int index;
  const ProjectDetail({super.key, required this.index});
  @override
  Widget build(BuildContext context) {
    var size=MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(alignment: Alignment.topCenter,child: Text(
          projectList[index].name,
          style: AppTextStyles.textStyleDmSansBold.copyWith(
              color: Colors.white,
              fontSize: 18),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),),
        Responsive.isMobile(context) ?  const SizedBox(height: AppTextStyles.defaultPadding/2,) : const SizedBox(height: AppTextStyles.defaultPadding,),
        Text(projectList[index].description,style: AppTextStyles.textStyleDmSansRegular.copyWith(color: Colors.grey,height: 1.5),maxLines: size.width>700 && size.width< 750 ? 3:  size.width<470  ? 2  : size.width>600 && size.width<700 ?     6:  size.width>900 && size.width <1060 ? 6: 4 ,overflow: TextOverflow.ellipsis,),
        const Spacer(),
        ProjectLinks(index: index,),
        const SizedBox(height: AppTextStyles.defaultPadding/2,),
      ],
    );
  }
}
