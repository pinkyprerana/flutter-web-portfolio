import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';
import 'package:flutter_portfolio/view/projects/components/project_info.dart';
import 'package:flutter_portfolio/view_model/riverpod/projects_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../model/project_model.dart';

class ProjectGrid extends ConsumerWidget {
  final int crossAxisCount;
  final double ratio;
  const ProjectGrid({super.key, this.crossAxisCount = 3,  this.ratio=1.3});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectsState = ref.watch(projectsNotifierProvider);
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      itemCount: projectList.length,
      gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount, childAspectRatio: ratio),
      itemBuilder: (context, index) {
        final isHovered = projectsState.hovers[index];
        return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(
                vertical: AppTextStyles.defaultPadding, horizontal: AppTextStyles.defaultPadding),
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
            child: ProjectStack(index: index)
        );
      },
    );
  }
}
