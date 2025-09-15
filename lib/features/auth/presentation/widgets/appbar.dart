import 'package:bookia/core/consts/assets.dart';
import 'package:bookia/core/route/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppBarAuth extends StatelessWidget implements PreferredSizeWidget {
  const AppBarAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor:
          Colors.transparent, // transparent appbar background color
      centerTitle: false,
      automaticallyImplyLeading: false,
      title: InkWell(
        onTap: () => NavigationData.pop(context),
        child: SvgPicture.asset(
          AssetsData.BackButton_svg,
          width: 40,
          height: 40,
        ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
