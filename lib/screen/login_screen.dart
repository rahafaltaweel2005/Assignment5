import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/presentation/button/custom_button.dart';
import 'item_screen/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final List<Widget> screen = [Text("home"), Text("settings"), Text("profile")];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Container(
          padding: EdgeInsetsGeometry.only(top: 70, left: 10, right: 10),
          child: Column(
            children: [
              Text(
                "Instagram",
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: size.height * 0.05),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "UserName".tr(),
                ),
              ),
              SizedBox(height: size.height * 0.02),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Password".tr(),
                ),
              ),
              SizedBox(height: size.height * 0.02),
              Row(
                children: [
                  Spacer(),
                  Text(
                    "Forget password?".tr(),
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.03),
              CustomButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                },
              ),
              Container(
                padding: EdgeInsetsGeometry.only(left: 130, top: 30),
                child: Row(
                  children: [
                    SvgPicture.asset("assets/images/svg/facebook.svg"),
                    SizedBox(width: size.width * 0.02),
                    Text(
                      "Log in with facebook".tr(),
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.05),
              Row(
                children: [
                  SizedBox(
                    width: size.width * 0.44,
                    child: Divider(
                      height: 1,
                      color: Colors.grey,
                      indent: 5,
                      endIndent: 40,
                    ),
                  ),
                  Text(
                    "OR",
                    style: TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                  SizedBox(
                    width: size.width * 0.44,
                    child: Divider(
                      height: 1,
                      color: Colors.grey,
                      endIndent: 5,
                      indent: 40,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsetsGeometry.only(left: 100, top: 40),
                child: Row(
                  children: [
                    Text(
                      "Don't have an account?".tr(),
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      " Sign up.".tr(),
                      style: TextStyle(color: Colors.blueAccent),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: size.height * 0.08,
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black12)),
        ),
        child: Center(
          child: Text(
            "Instagram from facebook".tr(),
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
