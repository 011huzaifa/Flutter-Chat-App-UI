import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:chatapp/repository/screens/profile/profilescreen.dart';
import 'package:chatapp/repository/screens/widgets/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class Otpscreen extends StatelessWidget {
  TextEditingController otpController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 20,
        color:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.textDarkMode
                : AppColors.textLightMode,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(8),
      ),
    );
    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      borderRadius: BorderRadius.circular(8),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        color:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.textFieldDarkMode
                : AppColors.textFieldLightMode,
      ),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.scaffoldDark
                : AppColors.scaffoldLight,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.customText(
              text: "Enter Code",
              context: context,
              fontsize: 24,
              fontweight: FontWeight.bold,
            ),
            SizedBox(height: 15),
            Uihelper.customText(
              text: "We have sent you an SMS with the code",
              fontsize: 14,
              context: context,
            ),
            Uihelper.customText(
              text: "to +62 1309 - 1710 - 1920",
              fontsize: 14,
              context: context,
            ),
            SizedBox(height: 15),
            Pinput(
              onCompleted: (value) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Profilescreen()),
                );
              },
              autofocus: true,
              controller: otpController,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: focusedPinTheme,
              submittedPinTheme: submittedPinTheme,
            ),
          ],
        ),
      ),
      floatingActionButton: TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context)=>Profilescreen())
          );
        },
        child: Text(
          "Resend",
          style: TextStyle(
            color:
                Theme.of(context).brightness == Brightness.dark
                    ? AppColors.optresenddarkmode
                    : AppColors.optresendlightmode,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
