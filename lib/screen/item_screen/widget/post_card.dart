import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../model/post_model.dart';

class PostCard extends StatelessWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(width: size.width * 0.03),
              CircleAvatar(
                backgroundImage: NetworkImage(post.prpfilePicture.toString()),
              ),
              SizedBox(width: size.width * 0.02),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.UserName,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(post.location),
                ],
              ),
              Spacer(),
              Icon(Icons.more_horiz),
            ],
          ),
          SizedBox(height: size.height * 0.01),
           SizedBox(
             height:size.height * 0.6 ,
             child: PageView.builder(
               scrollDirection: Axis.horizontal,
               itemCount: post.postURL.length,
               itemBuilder: (context, index) {

                  return Image.network(post.postURL[index]);
                },),
           )
           ,

          SizedBox(height: size.height * 0.01),
          Row(
            spacing: 10,
            children: [
              SizedBox(width: size.width * 0.03),
              SvgPicture.asset("assets/images/svg/Like.svg"),
              SvgPicture.asset("assets/images/svg/Comment.svg"),
              SvgPicture.asset("assets/images/svg/Messanger.svg"),
              SizedBox(width: size.width * 0.17),
              if(post.postURL.length>1)
               SvgPicture.asset("assets/images/svg/Pagination.svg") ,

              Spacer(),
              SvgPicture.asset("assets/images/svg/Save.svg"),
              SizedBox(width: size.width * 0.01),
            ],
          ),
          SizedBox(height: size.height * 0.01),
          Row(
            spacing: 5,
            children: [
              SizedBox(width: size.width * 0.05),
              Text(
                post.UserName,
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(post.description),
            ],
          ),
          SizedBox(height: size.height * 0.01),
        ],
      ),
    );
  }
}
