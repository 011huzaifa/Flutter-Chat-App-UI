import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:chatapp/repository/screens/otp/otpscreen.dart';
import 'package:chatapp/repository/screens/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  // const Loginscreen({super.key});
  TextEditingController phoneNumberController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.scaffoldDark
                : AppColors.scaffoldLight,
                leading: IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon: Icon(Icons.arrow_back_ios_new_rounded)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.customText(
              text: "Enter Your Phone Number",
              fontsize: 24,
              fontweight: FontWeight.bold,
              context: context,
            ),
            SizedBox(height: 15),
            Uihelper.customText(
              text: "Please confirm your country code and enter",
              fontsize: 14,
              context: context,
            ),
            Uihelper.customText(
              text: "your phone number",
              fontsize: 14,
              context: context,
            ),
            SizedBox(height: 15),
            Uihelper.customTextField(
              controller: phoneNumberController,
              text: "Phone Number",
              textinputtype: TextInputType.number,
              context: context,
              icondata: Icons.phone,
              margin: 23,
            ),
          ],
        ),
      ),
      floatingActionButton: Uihelper.customButton(
        buttonlabel: "Continue",
        callback: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context)=>Otpscreen())
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
