import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:chatapp/domain/constants/appthemes.dart';
import 'package:chatapp/domain/constants/cubits/themecubits.dart';
import 'package:chatapp/repository/screens/login/loginscreen.dart';
import 'package:chatapp/repository/screens/more/more_screen.dart';
import 'package:chatapp/repository/screens/widgets/uihelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark? AppColors.scaffoldDark: AppColors.scaffoldLight,
        actions: [
          IconButton(
            onPressed: () {
              BlocProvider.of<Themecubits>(context).toggleTheme();
            },
            icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.customImage(imgURL: Theme.of(context).brightness==Brightness.dark? 'Illustration-dark-mode.png': 'Illustration-light-mode.png'),
            SizedBox(height: 20),
            Uihelper.customText(
              text: "Connect easily with your family",
              fontsize: 24,
              fontweight: FontWeight.bold,
              textalign: TextAlign.center,
              context: context,
            ),
            Uihelper.customText(
              text: "and friends over countries",
              fontsize: 24,
              fontweight: FontWeight.bold,
              textalign: TextAlign.center,
              context: context,
            ),
          ],
        ),
      ),
      floatingActionButton: Uihelper.customButton(
        buttonlabel: "Start Messaging",
        callback: () {
          
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context)=>MoreScreen())
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
