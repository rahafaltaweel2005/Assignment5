import 'dart:io';

import 'package:assignment5/model/store_model.dart';
import 'package:assignment5/screen/item_screen/profile_screen.dart';
import 'package:assignment5/screen/item_screen/search_screen.dart';
import 'package:assignment5/screen/item_screen/widget/chat_card.dart';
import 'package:assignment5/screen/item_screen/widget/post_card.dart';
import 'package:assignment5/screen/item_screen/widget/story_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/utils/image_helper.dart';
import '../../model/chat_model.dart';
import '../../model/post_model.dart';
import 'likes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  File? selectedImage;
  List<StoreModel> story = [
    StoreModel(
      userName: "your story",
      ImageURL:
          "https://i.pinimg.com/1200x/03/e1/80/03e180f1388108f84eb89a46d016785c.jpg",
    ),
    StoreModel(
      userName: "Noor",
      ImageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
    ),
    StoreModel(
      userName: "Lina",
      ImageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    StoreModel(
      userName: "Deema",
      ImageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
    StoreModel(
      userName: "Tala",
      ImageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    StoreModel(
      userName: "Ayah",
      ImageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
  ];
  List<PostModel> post = [
    PostModel(
      prpfilePicture:
          "https://i.pinimg.com/1200x/03/e1/80/03e180f1388108f84eb89a46d016785c.jpg",
      location: "Amman,Jordan",
      UserName: "Rahaf_5",
      postURL: [
        "https://i.pinimg.com/736x/b6/40/ae/b640ae2f238489e41a51bbbda8fae47d.jpg",
        "https://i.pinimg.com/736x/72/fd/a1/72fda17caf7cd8c69eb50592fead8471.jpg",
        "https://i.pinimg.com/736x/b6/40/ae/b640ae2f238489e41a51bbbda8fae47d.jpg",
      ],
      description: "A little floral magic.",
    ),
    PostModel(
      prpfilePicture:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
      location: "Irbid, Jordan",
      UserName: "Noor",
      postURL: [
        "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
      ],
    ),
    PostModel(
      prpfilePicture:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
      UserName: "Lina",
      postURL: [
        "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
      ],
    ),
    PostModel(
      prpfilePicture:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
      location: "Amman, Jordan",
      UserName: "Deema",
      postURL: [
        "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
      ],
    ),
    PostModel(
      prpfilePicture:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
      location: "Madaba, Jordan",
      UserName: "Tala",
      postURL: [
        "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
      ],
    ),
    PostModel(
      prpfilePicture:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
      UserName: "Ayah",
      postURL: [
        "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
      ],
    ),
  ];
  List<ChatModel> chats = [
    ChatModel(
      name: "Rahaf",
      lastMassage: "last massage",
      time: "1:00 PM",
      imageURL:
          "https://i.pinimg.com/736x/1c/85/2e/1c852ea928150dfcf54c5457dbca0a35.jpg",
    ),
    ChatModel(
      name: "Noor",
      lastMassage: "last massage",
      time: "11:00 AM",
      imageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
    ),
    ChatModel(
      name: "Lina",
      lastMassage: "last massage",
      time: "5:30 AM",
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    ChatModel(
      name: "Dima",
      lastMassage: "last massage",
      time: "11:00 PM",
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
    ChatModel(
      name: "Rahaf",
      lastMassage: "last massage",
      time: "1:00 PM",
      imageURL:
          "https://i.pinimg.com/736x/1c/85/2e/1c852ea928150dfcf54c5457dbca0a35.jpg",
    ),
    ChatModel(
      name: "Noor",
      lastMassage: "last massage",
      time: "11:00 AM",
      imageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
    ),
    ChatModel(
      name: "Lina",
      lastMassage: "last massage",
      time: "5:30 AM",
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    ChatModel(
      name: "Dima",
      lastMassage: "last massage",
      time: "11:00 PM",
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
    ChatModel(
      name: "Rahaf",
      lastMassage: "last massage",
      time: "1:00 PM",
      imageURL:
          "https://i.pinimg.com/736x/1c/85/2e/1c852ea928150dfcf54c5457dbca0a35.jpg",
    ),
    ChatModel(
      name: "Noor",
      lastMassage: "last massage",
      time: "11:00 AM",
      imageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
    ),
    ChatModel(
      name: "Lina",
      lastMassage: "last massage",
      time: "5:30 AM",
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    ChatModel(
      name: "Dima",
      lastMassage: "last massage",
      time: "11:00 PM",
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () async {
            final ImageHelper imageHelper = ImageHelper();
            File? image = await imageHelper.pickFromCamera();
            if (image != null) {
              setState(() {
                selectedImage = image;
              });
            }
          },
          icon: SvgPicture.asset(
            "assets/images/svg/Camera Icon.svg",
            fit: BoxFit.none,
          ),
        ),
        title: Text(
          "Instagram",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        actions: [
          SvgPicture.asset("assets/images/svg/IGTV.svg"),
          SizedBox(width: size.width * 0.02),
          SvgPicture.asset("assets/images/svg/Messanger.svg"),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: size.height * 0.15,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: story.length,
              itemBuilder: (BuildContext context, int index) {
                return StoryCard(store: story[index]);
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: post.length,
              itemBuilder: (context, index) {
                return PostCard(post: post[index]);
              },
            ),
          ),
        ],
      ),
      endDrawer: Drawer(
        width: size.width * 0.99,
        child: Column(
          children: [
            SizedBox(height: size.height * 0.09),
            Row(
              children: [
                SvgPicture.asset("assets/images/svg/Shape.svg"),
                SizedBox(width: size.width * 0.4),
                Text(
                  "Rahaf_5",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SvgPicture.asset("assets/images/svg/Accounts List.svg"),
                Spacer(),
                Icon(Icons.add),
              ],
            ),
            SizedBox(
              width: size.width * 0.9,
              height: 40,
              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Search",
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return Divider();
                },
                itemCount: chats.length,
                itemBuilder: (context, index) {
                  return ChatCard(chat: chats[index]);
                },
              ),
            ),
            SizedBox(
              width: size.width * 0.9,
              height: size.height*0.06,
              child: IconButton(
                onPressed: () async {
                  final ImageHelper imageHelper = ImageHelper();
                  File? image = await imageHelper.pickFromCamera();
                  if (image != null) {
                    setState(() {
                      selectedImage = image;
                    });
                  }
                },
                icon: SvgPicture.asset(
                  "assets/images/svg/Camera Icon.svg",
                  fit: BoxFit.none,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(5),
        child: Row(
          spacing: 5,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return HomeScreen();
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                elevation: 0,
                shadowColor: Colors.transparent,
              ),
              child: SvgPicture.asset("assets/images/svg/Home.svg"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SearchScreen();
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                elevation: 0,
                shadowColor: Colors.transparent,
              ),
              child: SvgPicture.asset("assets/images/svg/Icon-2.svg"),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                elevation: 0,
                shadowColor: Colors.transparent,
              ),
              child: SvgPicture.asset("assets/images/svg/Add.svg"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return LikesScreen();
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                elevation: 0,
                shadowColor: Colors.transparent,
              ),
              child: SvgPicture.asset("assets/images/svg/Like.svg"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ProfileScreen();
                    },
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                elevation: 0,
                shadowColor: Colors.transparent,
              ),
              child: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://i.pinimg.com/1200x/03/e1/80/03e180f1388108f84eb89a46d016785c.jpg",
                ),
                radius: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
