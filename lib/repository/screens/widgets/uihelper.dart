import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Uihelper {
  static customImage({required String imgURL}) {
    return Image.asset("assets/images/$imgURL");
  }

  static customText({
    required String text,
    double? fontsize,
    FontWeight? fontweight,
    Color? color,
    TextAlign? textalign,
    required BuildContext context,
  }) {
    return Text(
      text,
      textAlign: textalign,
      style: TextStyle(
        fontSize: fontsize,
        color:
            color ??
            ((Theme.of(context).brightness == Brightness.dark)
                ? AppColors.textDarkMode
                : AppColors.textLightMode),
        fontWeight: fontweight ?? FontWeight.normal,
      ),
    );
  }

  static customButton({
    required String buttonlabel,
    required VoidCallback callback,
    Color? buttoncolor,
  }) {
    return SizedBox(
      height: 48,
      width: 327,
      child: ElevatedButton(
        onPressed: () {
          callback();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor:
              Theme.of(context).brightness == Brightness.dark
                  ? AppColors.buttonDarkMode
                  : AppColors.buttonLightMode,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(45),
          ),
        ),
        child: Text(
          buttonlabel,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  static customTextField({
    required TextEditingController controller,
    required String text,
    required TextInputType textinputtype,
    required BuildContext context,
    required IconData icondata,
    margin,
  }) {
    return Container(
      height: 40,
      width: double.infinity,
      decoration: BoxDecoration(
        color:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.containerdarkmode
                : AppColors.containerlightmode,
        borderRadius: BorderRadius.circular(5),
      ),
      margin: EdgeInsets.symmetric(horizontal: margin),
      child: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: TextField(
          controller: controller,
          keyboardType: textinputtype,
          decoration: InputDecoration(
            hintText: text,
            prefixIcon: Icon(icondata),
            hintStyle: TextStyle(
              color:
                  Theme.of(context).brightness == Brightness.dark
                      ? AppColors.hintdarkmode
                      : AppColors.hintlightmode,
              fontSize: 14,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
