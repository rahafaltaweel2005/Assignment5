import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/utils/image_helper.dart';
import '../../../model/chat_model.dart';
class ChatCard extends StatelessWidget {
  final ChatModel chat;
  const ChatCard({super.key,required this.chat});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

      return Row(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey,width: 3),
            ),
            child: CircleAvatar(
              backgroundImage: NetworkImage(chat.imageURL),
              maxRadius: 30,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(chat.name, style: TextStyle(fontWeight: FontWeight.w600),),
              Row(
                children: [
                  Text(chat.lastMassage ,style: TextStyle(color: Colors.grey),),
                  SizedBox(width: size.width*0.3,),
                  Text(chat.time ,style: TextStyle(color: Colors.grey))
                ],
              ),
            ],
          ),
          SvgPicture.asset(
            "assets/images/svg/Camera Icon.svg",

          ),
        ],
      );
  }
}
