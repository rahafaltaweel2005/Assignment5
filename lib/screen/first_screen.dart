import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../core/presentation/button/custom_button.dart';
import 'login_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Center(
        child: Container(
          padding: EdgeInsetsGeometry.only(top: 300),
          child: Column(
            children: [
              Text(
                "Instagram",
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: size.height * 0.05),
              CircleAvatar(
                maxRadius: 70,
                backgroundImage: NetworkImage(
                  "https://i.pinimg.com/1200x/03/e1/80/03e180f1388108f84eb89a46d016785c.jpg",
                ),
              ),
              SizedBox(height: size.height * 0.01),
              Text(
                "Rahaf_5",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: size.height * 0.01),
              CustomButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
              ),
              SizedBox(height: size.height * 0.03),
              Text(
                "Switch accounts".tr(),
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: size.height * 0.1,
        padding: EdgeInsetsGeometry.only(left: 100, bottom: 35),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black12)),
        ),
        child: Row(
          children: [
            Text(
              "Don't have an account?".tr(),
              style: TextStyle(color: Colors.grey),
            ),
            Text(" Sign up.".tr(), style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
