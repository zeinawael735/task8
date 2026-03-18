import 'package:flutter/material.dart';

class Notificationscreen extends StatelessWidget {
  const Notificationscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Notification",
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: .bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 300, top: 50, bottom: 20),
            child: Text(
              "Current",
              style: TextStyle(
                color: Colors.black,
                fontWeight: .bold,
                fontSize: 22,
              ),
            ),
          ),
          Center(
            child: Container(
              width: 400,
              height: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Color(0xffE8E8E8)),
              ),
              child: Row(
                spacing: 20,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Image.asset(
                      "assets/images/fisher.png",
                      height: 70,
                      width: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: .center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 65),
                        child: Text(
                          "Carrie Fisher",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 17,
                            fontWeight: .bold,
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      Row(
                        spacing: 10,
                        children: [
                          Text(
                            "On the way",
                            style: TextStyle(
                              color: Colors.blueAccent,
                              fontWeight: .bold,
                              fontSize: 15,
                            ),
                          ),
                          Image.asset("assets/images/Ellipse.png"),
                          Text(
                            "1 items",
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: .bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
          ),
          
          Padding(
            padding: const EdgeInsets.only(top: 30,right: 250,bottom: 25),
            child: Text("October 2021",style: TextStyle(fontSize: 22,fontWeight: .bold,color: Colors.black),),
          ),
          Container(
            width: 400,
            height: 320,
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xffE8E8E8)),
              borderRadius: BorderRadius.circular(15)
            ),
            child: Column(
              children: [
              Center(
child: Container(
width: 400,
height: 90,
decoration: BoxDecoration(
borderRadius: BorderRadius.circular(20),

),
child: Row(
spacing: 20,
children: [
Padding(
padding: const EdgeInsets.only(left: 20),
child: Image.asset(
"assets/images/davinchi.png",
height: 70,
width: 70,
fit: BoxFit.cover,
),
),
Column(
mainAxisAlignment: .center,
children: [
Padding(
padding: const EdgeInsets.only(right: 30),
child: Text(
"The Da vinci Code",
style: TextStyle(
color: Colors.black,
fontSize: 17,
fontWeight: .bold,
),
),
),

SizedBox(height: 15),

Row(
spacing: 10,
children: [
Text(
"Delivered",
style: TextStyle(
color: Color(0xff18A057),
fontWeight: .bold,
fontSize: 15,
),
),
Image.asset("assets/images/Ellipse.png"),
Text(
"1 items",
style: TextStyle(
color: Colors.grey,
fontWeight: .bold,
fontSize: 15,
),
),
],
),
],
),
],
),
),

),
                Divider(
                  color: Color(0xffE8E8E8),
                  thickness: 2,
                ),

Center(
child: Container(
width: 400,
height: 90,
decoration: BoxDecoration(


),
child: Row(
spacing: 20,
children: [
Padding(
padding: const EdgeInsets.only(left: 20),
child: Image.asset(
"assets/images/fisher2.png",
height: 70,
width: 70,
fit: BoxFit.cover,
),
),
Column(
mainAxisAlignment: .center,
children: [
Padding(
padding: const EdgeInsets.only(right: 65),
child: Text(
"Carrie Fisher",
style: TextStyle(
color: Colors.black,
fontSize: 17,
fontWeight: .bold,
),
),
),

SizedBox(height: 15),

Row(
spacing: 10,
children: [
Text(
"Delivered",
style: TextStyle(
color: Color(0xff18A057),
fontWeight: .bold,
fontSize: 15,
),
),
Image.asset("assets/images/Ellipse.png"),
Text(
"5 items",
style: TextStyle(
color: Colors.grey,
fontWeight: .bold,
fontSize: 15,
),
),
],
),
],
),
],
),
),

),
                Divider(
                  color: Color(0xffE8E8E8),
                  thickness: 2,
                ),

Center(
child: Container(
width: 400,
height: 90,
decoration: BoxDecoration(
borderRadius: BorderRadius.circular(20),

),
child: Row(
spacing: 20,
children: [
Padding(
padding: const EdgeInsets.only(left: 20),
child: Image.asset(
"assets/images/waiting.png",
height: 70,
width: 70,
fit: BoxFit.cover,
),
),
Column(
mainAxisAlignment: .center,
children: [
Padding(
padding: const EdgeInsets.only(right: 65),
child: Text(
"The Waiting",
style: TextStyle(
color: Colors.black,
fontSize: 17,
fontWeight: .bold,
),
),
),

SizedBox(height: 15),

Row(
spacing: 10,
children: [
Text(
"Cancelled",
style: TextStyle(
color: Colors.red,
fontWeight: .bold,
fontSize: 15,
),
),
Image.asset("assets/images/Ellipse.png"),
Text(
"2 items",
style: TextStyle(
color: Colors.grey,
fontWeight: .bold,
fontSize: 15,
),
),
],
),
],
),
],
),
),

),

              ],
            ),
          )
        ],
      ),
    );
  }
}
