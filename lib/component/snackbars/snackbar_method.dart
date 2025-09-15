import 'package:bookia/utils/colors.dart';
import 'package:flutter/material.dart';

SnackBar MainSnackBar(String? message) {
  return SnackBar(
    content: Center(
      child: Text(
        message ?? '',
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    ),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      side: BorderSide(width: 1, color: ColorsData.White),
      borderRadius: BorderRadius.circular(8),
    ),
    backgroundColor: ColorsData.Primary,
    margin: const EdgeInsets.fromLTRB(20, 0, 20, 40),
    duration: const Duration(seconds: 10),
  );
}
