import 'package:bookia/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PageTitleAuth extends StatelessWidget {
  const PageTitleAuth({super.key, required this.title, this.description});

  final String title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(30),
        Text(
          title,
          style: StyleData.Dark30.copyWith(fontWeight: FontWeight.bold),
        ),
        if (description != null)
          Column(
            children: [Gap(10), Text(description!, style: StyleData.Gray16)],
          ),
        Gap(60),
      ],
    );
  }
}
