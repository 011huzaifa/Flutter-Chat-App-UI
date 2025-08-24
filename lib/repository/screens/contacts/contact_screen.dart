import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:chatapp/repository/screens/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  // const ContactScreen({super.key});
  TextEditingController searchInputController = TextEditingController();
  var contacts = [
    {
      "image": "contact-avatar-1.png",
      "name": "Athalia Putri",
      "lastseen": "Last seen yesterday",
    },
    {
      "image": "contact-avatar-2.png",
      "name": "Erlan Sadewa",
      "lastscreen": "Online",
    },
    {
      "image": "contact-avatar-3.png",
      "name": "Midala Huera",
      "lastseem": "Last seen 3 hours ago",
    },
    {
      "image": "contact-avatar-4.png",
      "name": "Nafisa Gitari",
      "lastseem": "Online",
    },
    {
      "image": "contact-avatar-5.png",
      "name": "Raki Devon",
      "lastseem": "Online",
    },
    {
      "image": "contact-avatar-6.png",
      "name": "Salsabila Akira",
      "lastseem": "Last seen 30 minutes ago",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Uihelper.customText(
          text: "Contacts",
          fontsize: 18,
          context: context,
        ),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.add))],
        backgroundColor:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.scaffoldDark
                : AppColors.scaffoldLight,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Uihelper.customTextField(
              controller: searchInputController,
              text: "Search",
              textinputtype: TextInputType.text,
              context: context,
              icondata: Icons.search,
              margin: 23,
            ),
            SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(left: 10),
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: (){},
                    leading: Uihelper.customImage(
                      imgURL: contacts[index]["image"].toString(),
                    ),
                    title: Uihelper.customText(text: contacts[index]["name"].toString(), fontsize: 14, context: context),
                    subtitle: Uihelper.customText(text: contacts[index]["lastseen"].toString(), fontsize: 12, context: context),
                  );
                },
                itemCount: contacts.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
