import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:chatapp/repository/screens/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  // const MoreScreen({super.key});
  var more = [
    {"icon": Icons.person, "label": "Account"},
    {"icon": Icons.chat_outlined, "label": "Chats"},
    {"icon": Icons.sunny, "label": "Appereance"},
    {"icon": Icons.notifications_outlined, "label": "Notification"},
    {"icon": Icons.privacy_tip_outlined, "label": "Privacy"},
    {"icon": Icons.folder_outlined, "label": "Data Usage"},
    {"icon": Icons.help_outline, "label": "Help"},
    {"icon": Icons.email_outlined, "label": "Invite Your Friends"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Uihelper.customText(
          text: "More",
          fontsize: 18,
          fontweight: FontWeight.w600,
          context: context,
        ),
        backgroundColor:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.scaffoldDark
                : AppColors.scaffoldLight,
      ),
      body: Center(
        child: Column(
          children: [
            ListTile(
              onTap: () {},
              leading:
                  Theme.of(context).brightness == Brightness.dark
                      ? Uihelper.customImage(imgURL: "avatar-dark-mode.png")
                      : Uihelper.customImage(imgURL: "avatar-light-mode.png"),
              title: Uihelper.customText(
                text: "Huzaifa",
                fontsize: 14,
                fontweight: FontWeight.w600,
                context: context,
              ),
              subtitle: Uihelper.customText(
                text: "+62 1309 - 1710 - 1920",
                fontsize: 12,
                context: context,
              ),
              trailing: IconButton(
                onPressed: () {},
                icon: Icon(Icons.chevron_right),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: (){},
                    leading: Icon(more[index]["icon"] as IconData),
                    title: Uihelper.customText(
                      text: more[index]["label"].toString(),
                      fontsize: 14,
                      fontweight: FontWeight.w600,
                      context: context,
                    ),
                    trailing: IconButton(onPressed: (){}, icon: Icon(Icons.chevron_right)),
                  );
                },
                itemCount: more.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
