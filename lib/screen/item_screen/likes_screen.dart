import 'package:assignment5/model/like_model.dart';
import 'package:assignment5/screen/item_screen/profile_screen.dart';
import 'package:assignment5/screen/item_screen/search_screen.dart';
import 'package:assignment5/screen/item_screen/widget/like_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'home_screen.dart';

class LikesScreen extends StatefulWidget {
  const LikesScreen({super.key});

  @override
  State<LikesScreen> createState() => _LikesScreenState();
}

class _LikesScreenState extends State<LikesScreen> {
  int currentIndex = 0;

  // Color buttonColors = Colors.blueAccent;
  // Color textColors = Colors.white;

  List<LikeModel> like = [
    LikeModel(
      prpfilePicture:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",

      UserName: "Noor",
      post:
          "https://i.pinimg.com/736x/b6/40/ae/b640ae2f238489e41a51bbbda8fae47d.jpg",
      description: "Liked your photo",
    ),
    LikeModel(
      prpfilePicture:
          "https://i.pinimg.com/736x/6c/5f/6f/6c5f6f7a251479ed480dd0b3074c56c8.jpg",

      UserName: "Noor",
      action: "Follow",
      description: "Started following you",
    ),
    LikeModel(
      prpfilePicture:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",

      UserName: "Lina",
      post:
          "https://i.pinimg.com/736x/b6/40/ae/b640ae2f238489e41a51bbbda8fae47d.jpg",
      description: "Liked your photo",
    ),
    LikeModel(
      prpfilePicture:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",

      UserName: "Lina",
      action: "Follow",
      description: "Started following you",
    ),
    LikeModel(
      prpfilePicture:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",

      UserName: "Deema",
      post:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
      description: "mentioned you in post",
    ),
  ];

  void updateAction(int index) {
    setState(() {
      if (like[index].action == "Message") {
        like[index].action = "Follow";
        // buttonColors = Colors.blueAccent;
        // textColors=Colors.white;
      } else {
        like[index].action = "Message";
        // buttonColors = Colors.white;
        // textColors=Colors.black;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        itemCount: like.length,
        itemBuilder: (context, index) {
          return LikeCard(
            like: like[index],
            onPressed: () {
              updateAction(index);
            },
            // buttonColors: buttonColors ,
            //   textColors:textColors,
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider();
        },
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(3),
        child: Row(
          spacing: 3,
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
              child: SvgPicture.asset("assets/images/svg/like2.svg"),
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
