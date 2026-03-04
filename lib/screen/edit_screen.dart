import 'package:flutter/material.dart';

import 'item_screen/profile_screen.dart';

class EditScreen extends StatefulWidget {
  const EditScreen({super.key});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 40,left: 10,right: 10),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 64,
              children: [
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
                  child: Text("Cancel", style: TextStyle(color: Colors.grey)),
                ),
                Text("Edit Profile"),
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
                  child: Text("Done", style: TextStyle(color: Colors.blueAccent)),
                ),
              ],
            ),

            Center(
              child: Column(
                spacing: 20,
                children: [
                  CircleAvatar(
                    maxRadius: 50,
                    backgroundImage: NetworkImage(
                      "https://i.pinimg.com/1200x/03/e1/80/03e180f1388108f84eb89a46d016785c.jpg",
                    ),
                  ),
                  Text(
                    "Change Profile Photo",
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                ],
              ),
            ),
            Row(
              spacing: 5,
              children: [
                SizedBox(width: size.width * 0.2, child: Text("Name")),
                SizedBox(width: size.width * 0.7, child: TextField()),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                SizedBox(width: size.width * 0.2, child: Text("Username")),
                SizedBox(width: size.width * 0.7, child: TextField()),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                SizedBox(width: size.width * 0.2, child: Text("Website")),
                SizedBox(width: size.width * 0.7, child: TextField()),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                SizedBox(width: size.width * 0.2, child: Text("Bio")),
                SizedBox(width: size.width * 0.7, child: TextField()),
              ],
            ),
            Divider(),
            Text(
              "Switch to Professional Account",
              style: TextStyle(color: Colors.blueAccent),
            ),
            SizedBox(height: size.height * 0.01),
            Text(
              "Private Information",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Row(
              spacing: 5,
              children: [
                SizedBox(width: size.width * 0.2, child: Text("Email")),
                SizedBox(width: size.width * 0.7, child: TextField()),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                SizedBox(width: size.width * 0.2, child: Text("Phone")),
                SizedBox(width: size.width * 0.7, child: TextField()),
              ],
            ),
            Row(
              spacing: 5,
              children: [
                SizedBox(width: size.width * 0.2, child: Text("Gender")),
                SizedBox(width: size.width * 0.7, child: TextField()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
