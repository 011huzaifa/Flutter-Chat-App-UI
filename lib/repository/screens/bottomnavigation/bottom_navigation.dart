import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:chatapp/repository/screens/chats/chatsscreen.dart';
import 'package:chatapp/repository/screens/contacts/contact_screen.dart';
import 'package:chatapp/repository/screens/more/more_screen.dart';
import 'package:flutter/material.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigation();
}

class _BottomNavigation extends State<BottomNavigation> {
  int index = 1;
  List<Widget> screens = [ContactScreen(), Chatsscreen(), MoreScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).brightness==Brightness.dark? AppColors.scaffoldDark: AppColors.scaffoldLight,
        selectedItemColor: Theme.of(context).brightness==Brightness.dark? AppColors.icondarkmode: AppColors.iconlightmode,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Contact"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chats"),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: "More"),
        ],
        onTap: (value) {
          setState(() => index = value);
        },
        currentIndex: index,
      ),
      body: IndexedStack(index: index, children: screens),
    );
  }
}
