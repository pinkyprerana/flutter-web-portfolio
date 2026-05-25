import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_text_styles.dart';

import 'knowledge.dart';

class Knowledges extends StatelessWidget {
  const Knowledges({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text('Hobby',style: AppTextStyles.textStyleDmSansMedium.copyWith(color: Colors.white),),
        ),
        const KnowledgeText(knowledge: 'Anchoring & Interviewing'),
        const KnowledgeText(knowledge: 'Coding & Learning'),
        const KnowledgeText(knowledge: 'Reading & Writing'),
        const KnowledgeText(knowledge: 'Travelling & Photography'),
      ],
    );
  }

}
