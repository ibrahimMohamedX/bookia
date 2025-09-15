import 'package:bookia/core/consts/consts.dart';
import 'package:bookia/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpWidget extends StatelessWidget {
  const OtpWidget({super.key, this.onCompleted});
  final void Function(String)? onCompleted;

  @override
  Widget build(BuildContext context) {
    final pinController = TextEditingController();
    return Pinput(
      length: 6,
      controller: pinController,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      defaultPinTheme: PinTheme(
        width: 60,
        height: 60,
        textStyle: const TextStyle(
          fontFamily: 'Urbanist',
          fontSize: 22,
          color: Colors.black,
          fontWeight: FontWeight.w700,
        ),
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: ColorsData.Primary),
          borderRadius: ConstData.Radius8,
        ),
      ),
      onCompleted: onCompleted,
    );
  }
}
