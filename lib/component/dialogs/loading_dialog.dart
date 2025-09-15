import 'package:bookia/core/consts/assets.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: LottieBuilder.asset(AssetsData.Loading_lottie, repeat: true),
    );
  }
}
