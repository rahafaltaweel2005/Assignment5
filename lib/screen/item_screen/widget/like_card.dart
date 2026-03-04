import 'package:flutter/material.dart';

import '../../../model/like_model.dart';

class LikeCard extends StatelessWidget {
  final LikeModel like;
  final VoidCallback onPressed;
  // final Color buttonColors;
  // final Color textColors;

  const LikeCard({
    super.key,
    required this.like,
    required this.onPressed,
    // this.buttonColors = Colors.blueAccent,
    // this.textColors = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Row(
        spacing: 5,
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(like.prpfilePicture),
            maxRadius: 30,
          ),
          Text(like.UserName, style: TextStyle(fontWeight: FontWeight.w500)),
          Text(like.description),
          Spacer(),
          like.post.isNotEmpty
              ? Image.network(like.post, height: 60, width: 60)
              : ElevatedButton(
                  onPressed: onPressed,
                  child: Text(
                    like.action,
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(),
                    backgroundColor: Colors.blueAccent,
                  ),
                ),
        ],
      ),
    );
  }
}
