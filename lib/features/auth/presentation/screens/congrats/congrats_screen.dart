import 'package:bookia/component/buttons/main_button.dart';
import 'package:bookia/core/consts/assets.dart';
import 'package:bookia/core/consts/consts.dart';
import 'package:bookia/core/route/routes.dart';
import 'package:bookia/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class CongratsScreen extends StatelessWidget {
  const CongratsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: ConstData.pagepadding20,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AssetsData.DoneIcon_svg,
                width: 100,
                height: 100,
              ),
              Gap(35),
              Text(
                'Password Changed!',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              Text(
                'Your password has been changed successfully.',
                style: StyleData.Gray15,
              ),
              Gap(40),
              MainButton(
                text: 'Back to login',
                // ontap:
                //     () => AppNavigator.pushAndRemoveUntil(
                //       context,
                //       Routes.loginScreen,
                //     ),
                ontap: () {
                  Navigator.popUntil(
                    context,
                    ModalRoute.withName(Routes.loginScreen),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
