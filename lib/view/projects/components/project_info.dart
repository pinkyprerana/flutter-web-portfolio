import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_colors.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';
import 'package:flutter_portfolio/view/projects/components/project_deatail.dart';
import 'package:flutter_portfolio/view_model/riverpod/projects_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../model/project_model.dart';
import 'image_viewer.dart';

class ProjectStack extends ConsumerWidget {
  const ProjectStack({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onHover: (value) {
        ref.read(projectsNotifierProvider.notifier).onHover(index, value);
      },
      onTap: () {
        ImageViewer(context,projectList[index].image);
      },
      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
          padding: const EdgeInsets.only(left: AppTextStyles.defaultPadding,right: AppTextStyles.defaultPadding,top: AppTextStyles.defaultPadding),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: AppColors.bgColor),
          duration: const Duration(milliseconds: 500),
          child: ProjectDetail(index: index,),
      ),
    );
  }
}
