import 'package:chatapp/domain/constants/appcolors.dart';
import 'package:chatapp/repository/screens/widgets/uihelper.dart';
import 'package:flutter/material.dart';

class Chatsscreen extends StatelessWidget {
  // const Chatsscreen({super.key});
  TextEditingController searchInputController = TextEditingController();
  var chats = [
    {
      "image": "contact-avatar-1.png",
      "name": "Athalia Putri",
      "message": "Good morning, did you sleep well?",
      "date": "Today",
      "unread_msg": 1
    },
    {
      "image": "contact-avatar-2.png",
      "name": "Raki Devon",
      "message": "How is it going?",
      "date": "Yesterday",
      "unread_msg": 12
    },
    {
      "image": "contact-avatar-3.png",
      "name": "Erlan Sadewa",
      "message": "Aight, noted",
      "date": "03/24",
      "unread_msg": 3
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Uihelper.customText(
          text: "Chats",
          fontsize: 18,
          context: context,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.mark_chat_unread_outlined),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ],
        backgroundColor:
            Theme.of(context).brightness == Brightness.dark
                ? AppColors.scaffoldDark
                : AppColors.scaffoldLight,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30),
          Row(
            children: [
              SizedBox(width: 20),
              Uihelper.customImage(imgURL: "add-story.png"),
              SizedBox(width: 20),
              Uihelper.customImage(imgURL: "chats-avatar1.png"),
              SizedBox(width: 20),
              Uihelper.customImage(imgURL: "chats-avatar2.png"),
            ],
          ),
          SizedBox(height: 15),
          Row(
            children: [
              SizedBox(width: 20),
              Uihelper.customText(
                text: "Add Story",
                fontsize: 12,
                fontweight: FontWeight.w600,
                context: context,
              ),
              SizedBox(width: 25),
              Uihelper.customText(
                text: "Sample 1",
                fontsize: 12,
                fontweight: FontWeight.w600,
                context: context,
              ),
              SizedBox(width: 25),
              Uihelper.customText(
                text: "Test 2",
                fontsize: 12,
                fontweight: FontWeight.w600,
                context: context,
              ),
            ],
          ),
          SizedBox(height: 15),
          Divider(color: Color(0XFFEDEDED), height: 1),
          SizedBox(height: 20),
          Uihelper.customTextField(
            margin: 20,
            controller: searchInputController,
            text: "Search",
            textinputtype: TextInputType.text,
            context: context,
            icondata: Icons.search,
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: (){},
                  leading: Uihelper.customImage(
                    imgURL: chats[index]["image"].toString(),
                  ),
                  title: Uihelper.customText(
                    text: chats[index]["name"].toString(),
                    fontsize: 14,
                    context: context,
                  ),
                  subtitle: Uihelper.customText(
                    text: chats[index]["message"].toString(),
                    fontsize: 12,
                    context: context,
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Uihelper.customText(text: chats[index]["date"].toString(), context: context),
                      SizedBox(height: 4,),
                      CircleAvatar(
                        radius: 9,
                        child: Uihelper.customText(text: chats[index]["unread_msg"].toString(), fontsize: 10, context: context),
                      )
                    ],
                  ),
                );
              },
              itemCount: chats.length,
            ),
          ),
        ],
      ),
    );
  }
}
