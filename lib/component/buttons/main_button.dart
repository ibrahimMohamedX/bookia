import 'package:bookia/core/consts/consts.dart';
import 'package:bookia/utils/colors.dart';
import 'package:bookia/utils/styles.dart';
import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  const MainButton({
    super.key,
    this.ontap,
    this.boxcolor = ColorsData.Primary,
    this.bordercolor = Colors.transparent,
    this.textcolor = ColorsData.White,
    required this.text,
  });
  final Function()? ontap;
  final String text;
  final Color boxcolor;
  final Color bordercolor;
  final Color textcolor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          color: boxcolor,
          borderRadius: ConstData.Radius8,
          border: Border.all(width: 1, color: bordercolor),
        ),
        child: Center(
          child: Text(
            text,
            style: StyleData.Font15.copyWith(
              color: textcolor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
