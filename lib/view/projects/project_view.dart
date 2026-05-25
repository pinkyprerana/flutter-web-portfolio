import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';
import 'package:flutter_portfolio/view_model/responsive.dart';
import 'package:flutter_portfolio/view/projects/components/title_text.dart';
import 'components/projects_grid.dart';
class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if(Responsive.isLargeMobile(context))const SizedBox(
            height: AppTextStyles.defaultPadding,
          ),
          const TitleText(prefix: 'Latest', title: 'Projects'),
          const SizedBox(
            height: AppTextStyles.defaultPadding,
          ),
          Expanded(
              child: Responsive(
                  desktop: const ProjectGrid(crossAxisCount: 3,),
                  extraLargeScreen: const ProjectGrid(crossAxisCount: 4,),
                  largeMobile: const ProjectGrid(crossAxisCount: 1,ratio: 1.8),
                  mobile: const ProjectGrid(crossAxisCount: 1,ratio: 1.5),
                  tablet: const ProjectGrid(ratio: 1.4,crossAxisCount: 2,)))
        ],
      ),
    );
  }
}







