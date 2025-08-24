import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:chatapp/repository/screens/bottomnavigation/bottom_navigation.dart';
import 'package:chatapp/repository/screens/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Profilescreen extends StatelessWidget {
  // const Profilescreen({super.key});
  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Uihelper.customText(text: "Profile", context: context),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        backgroundColor:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.scaffoldDark
                : AppColors.scaffoldLight,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.customImage(
              imgURL:
                  Theme.of(context).brightness == Brightness.dark
                      ? 'avatar-dark-mode.png'
                      : 'avatar-light-mode.png',
            ),
            SizedBox(height: 35),
            Uihelper.customTextField(
              controller: firstName,
              text: "First Name (Reuired)",
              textinputtype: TextInputType.name,
              context: context,
              icondata: Icons.person,
              margin: 23,
            ),
            SizedBox(height: 16),
            Uihelper.customTextField(
              controller: lastName,
              text: "Last Name (Required)",
              textinputtype: TextInputType.name,
              context: context,
              icondata: Icons.person,
              margin: 23,
            ),
          ],
        ),
      ),
      floatingActionButton: Uihelper.customButton(buttonlabel: "Save", callback: (){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context)=>BottomNavigation())
        );
      }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
