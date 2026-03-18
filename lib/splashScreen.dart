import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:task8/homeScreen.dart';
import 'package:task8/loginScreen.dart';
import 'package:task8/onBoarding.dart';

class splashScreen extends StatefulWidget {
  const splashScreen({super.key});

  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3)
        ,
            () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => onBoarding()),
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff54408C),
      body: Center(
        child: FadeInLeft(child: Image.asset("assets/images/bazar.png")),
      ),
    );
  }
}
