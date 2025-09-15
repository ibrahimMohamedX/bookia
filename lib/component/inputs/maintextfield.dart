import 'package:bookia/core/consts/assets.dart';
import 'package:bookia/core/consts/consts.dart';
import 'package:bookia/utils/colors.dart';
import 'package:bookia/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MainTextField extends StatefulWidget {
  const MainTextField({
    super.key,
    this.textcontroller,
    this.ispass = false,
    required this.hinttext,
    this.validator,
  });
  final TextEditingController? textcontroller;
  final String? Function(String?)? validator;
  final bool ispass;
  final String hinttext;

  @override
  State<MainTextField> createState() => _MainTextFieldState();
}

class _MainTextFieldState extends State<MainTextField> {
  bool isobscure = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.textcontroller,
      validator: widget.validator,
      obscureText: widget.ispass && isobscure,
      decoration: InputDecoration(
        filled: true,
        fillColor: ColorsData.Hover,
        hintText: widget.hinttext,
        suffixIcon:
            widget.ispass
                ? Padding(
                  padding: EdgeInsets.all(8),
                  child: InkWell(
                    onTap:
                        () => setState(() {
                          isobscure = !isobscure;
                        }),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(AssetsData.EyeIcon_svg, width: 20),
                      ],
                    ),
                  ),
                )
                : null,
        hintStyle: StyleData.Gray15,
        border: OutlineInputBorder(
          borderRadius: ConstData.Radius8,
          borderSide: BorderSide(width: 1, color: ColorsData.Border),
        ),
      ),
    );
  }
}
