import 'package:bookia/component/buttons/main_button.dart';
import 'package:bookia/core/consts/assets.dart';
import 'package:bookia/core/route/navigation.dart';
import 'package:bookia/core/route/routes.dart';
import 'package:bookia/utils/colors.dart';
import 'package:bookia/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset(AssetsData.Welcome_png, fit: BoxFit.cover),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(color: Colors.black12),
          ),
          Positioned(
            left: 20,
            right: 20,
            top: 0,
            bottom: 0,
            child: Column(
              spacing: 30,
              children: [
                Spacer(),
                SvgPicture.asset(AssetsData.logo_svg),
                Text(
                  'Order Your Book Now!',
                  style: StyleData.Font20.copyWith(color: ColorsData.Dark),
                ),
                Spacer(flex: 3),
                MainButton(
                  text: 'Login',
                  ontap:
                      () => NavigationData.pushTo(context, Routes.loginScreen),
                ),
                MainButton(
                  text: 'Register',
                  ontap:
                      () =>
                          NavigationData.pushTo(context, Routes.registerScreen),
                  boxcolor: ColorsData.White,
                  bordercolor: ColorsData.Dark,
                  textcolor: ColorsData.Dark,
                ),
                Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
