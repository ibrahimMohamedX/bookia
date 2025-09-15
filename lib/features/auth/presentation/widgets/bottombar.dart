import 'package:bookia/utils/colors.dart';
import 'package:bookia/utils/styles.dart';
import 'package:flutter/material.dart';

class BottomBarAuth extends StatelessWidget {
  const BottomBarAuth({
    super.key,
    required this.stattext,
    required this.linktext,
    this.ontap,
  });
  final String stattext;
  final String linktext;
  final void Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Row(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(stattext),
          InkWell(
            onTap: ontap,
            child: Text(
              linktext,
              style: StyleData.Font15.copyWith(color: ColorsData.Primary),
            ),
          ),
        ],
      ),
    );
  }
}
