import 'package:assignment5/model/item_model.dart';
import 'package:assignment5/screen/item_screen/profile_screen.dart';
import 'package:assignment5/screen/item_screen/widget/item.dart';
import 'package:assignment5/screen/item_screen/widget/item_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../model/search_model.dart';
import 'home_screen.dart';
import 'likes_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int currentIndex = 0;
  List<SearchModel> searchPost = [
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
    SearchModel(
      imageURL:
          "https://i.pinimg.com/736x/ee/d0/01/eed001bcd35016fa9823c973d29e5c06.jpg",
    ),
    SearchModel(
      imageURL:
          "https://i.pinimg.com/474x/a1/ce/48/a1ce4846119a533e292b6115f6834a1f.jpg",
    ),
  ];
  List<ItemModel> item = [
    ItemModel(itemIcon: "assets/images/svg/IGTV2.svg", itemName: "IGTV"),
    ItemModel(itemIcon: "assets/images/svg/shop.svg", itemName: "Shop"),
    ItemModel(itemName: "Style"),
    ItemModel(itemName: "Sports"),
    ItemModel(itemName: "Atuo"),
    ItemModel(itemIcon: "assets/images/svg/IGTV2.svg", itemName: "IGTV"),
    ItemModel(itemIcon: "assets/images/svg/shop.svg", itemName: "Shop"),
    ItemModel(itemName: "Style"),
    ItemModel(itemName: "Sports"),
    ItemModel(itemName: "Atuo"),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        padding: EdgeInsetsGeometry.only(top: 40),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 5,
              children: [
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
                SvgPicture.asset("assets/images/svg/Live.svg"),
              ],
            ),
            SizedBox(
              height: size.height * 0.04,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: item.length,
                itemBuilder: (context, index) {
                  return Item(item: item[index]);
                },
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
              child: SvgPicture.asset("assets/images/svg/Search.svg"),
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
