import 'package:assignment5/screen/item_screen/search_screen.dart';
import 'package:assignment5/screen/item_screen/widget/highlights_card.dart';
import 'package:assignment5/screen/item_screen/widget/item_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../model/search_model.dart';
import '../../model/store_model.dart';
import '../edit_screen.dart';
import 'home_screen.dart';
import 'likes_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int currentIndex = 0;
  List<StoreModel> story = [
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
  List<SearchModel> searchPost = [
    SearchModel(
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/1200x/03/e1/80/03e180f1388108f84eb89a46d016785c.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/1200x/03/e1/80/03e180f1388108f84eb89a46d016785c.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: SizedBox(
          width: size.width * 0.3,
          child: Row(
            spacing: 5,
            children: [
              SvgPicture.asset("assets/images/svg/Private Icon.svg"),
              Text(
                "Rahaf_5",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SvgPicture.asset("assets/images/svg/Accounts List.svg"),
            ],
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Column(
            children: [
              Row(
                spacing: 20,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey, width: 3),
                        ),
                        child: CircleAvatar(
                          maxRadius: 50,
                          backgroundImage: NetworkImage(
                            "https://i.pinimg.com/1200x/03/e1/80/03e180f1388108f84eb89a46d016785c.jpg",
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsetsGeometry.only(left: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Rahaf",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text("Software engineering"),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        searchPost.length.toString(),
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                      Text("Posts"),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "181",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                      Text("followers"),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "201",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                      Text("following"),
                    ],
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return EditScreen();
                      },
                    ),
                  );
                },
                child: Text(
                  "Edit profile",
                  style: TextStyle(color: Colors.black),
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(),
                  backgroundColor: Colors.white,
                  minimumSize: Size(350, 40),
                ),
              ),
              SizedBox(
                height: size.height * 0.15,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: size.width * 0.2,
                      padding: EdgeInsetsGeometry.only(
                        left: 3,
                        right: 3,
                        top: 10,
                      ),
                      child: Column(
                        spacing: 5,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey, width: 3),
                            ),
                            child: ElevatedButton(
                              onPressed: () {},
                              child: Icon(
                                Icons.add,
                                size: 40,
                                color: Colors.grey,
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                elevation: 0,
                                shadowColor: Colors.transparent,
                                padding: EdgeInsets.all(4),
                                shape: CircleBorder(),
                                minimumSize: Size(60, 60),
                              ),
                            ),
                          ),
                          Text("New"),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: story.length,
                        itemBuilder: (BuildContext context, int index) {
                          return HighlightsCard(store: story[index]);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 150,
              children: [
                SvgPicture.asset("assets/images/svg/Grid Icon.svg"),
                SvgPicture.asset("assets/images/svg/Tags Icon.svg"),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(0),
              itemCount: searchPost.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                return ItemGrid(searchPost: searchPost[index]);
              },
            ),
          ),
        ],
      ),
      endDrawer: Drawer(
        child: Column(
          children: [
            SizedBox(
              height: size.height * 0.9,
              child: ListView(
                padding: EdgeInsetsGeometry.only(top: 50, left: 20),
                children: [
                  Row(
                    spacing: 6,
                    children: [
                      Text(
                        "Rahaf_5",
                        style: TextStyle(color: Colors.black, fontSize: 20),
                      ),
                      SvgPicture.asset("assets/images/svg/Accounts List.svg"),
                    ],
                  ),
                  ListTile(
                    title: Text("Archive"),
                    leading: SvgPicture.asset("assets/images/svg/archive.svg"),
                  ),
                  ListTile(
                    title: Text("Your Activity"),
                    leading: SvgPicture.asset(
                      "assets/images/svg/yourActivity.svg",
                    ),
                  ),
                  ListTile(
                    title: Text("Nametag"),
                    leading: SvgPicture.asset("assets/images/svg/Live.svg"),
                  ),
                  ListTile(
                    title: Text("Saved"),
                    leading: SvgPicture.asset("assets/images/svg/Save.svg"),
                  ),
                  ListTile(
                    title: Text("Close friends"),
                    leading: SvgPicture.asset(
                      "assets/images/svg/closeFriend.svg",
                    ),
                  ),
                  ListTile(
                    title: Text("Discover people"),
                    leading: SvgPicture.asset("assets/images/svg/discover.svg"),
                  ),
                  ListTile(
                    title: Text("Open facebook"),
                    leading: SvgPicture.asset(
                      "assets/images/svg/facebook2.svg",
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            ListTile(
              title: Text("Settings"),
              leading: SvgPicture.asset("assets/images/svg/settings.svg"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(5),
        child: Row(
          spacing: 4,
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
              child: SvgPicture.asset("assets/images/svg/Home_outline.svg"),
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
