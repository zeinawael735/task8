import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:task8/homeScreen.dart';
import 'package:task8/loginScreen.dart';

class DataModel {
  String imageUrl;
  String title;
  String desc;
  DataModel({required this.imageUrl, required this.title, required this.desc});
}

class onBoarding extends StatefulWidget {
  onBoarding({super.key});

  @override
  State<onBoarding> createState() => _onBoardingState();
}

class _onBoardingState extends State<onBoarding> {
  List<DataModel> datalist = [
    DataModel(
      imageUrl: "assets/images/office.png",
      title: "Now reading books \nwill be easier",
      desc:
          " Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.",
    ),
    DataModel(
      imageUrl: "assets/images/secondimage.png",
      title: "Your Bookish Soulmate \nAwaits",
      desc:
          "Let us be your guide to the perfect read.\n Discover books tailored to your tastes \nfor a truly rewarding experience.",
    ),
    DataModel(
      imageUrl: "assets/images/3rdimage.png",
      title: "Start Your Adventure",
      desc:
          "Ready to embark on a quest for ,\ninspiration and knowledge? Your,\n adventure begins now. Let's go!",
    ),
  ];
  int currentindex = 0;
  final PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        spacing: 35,
        children: [
          SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.only(right: 255),
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Loginscreen()),
                );
              },
              child: Text(
                "Skip",
                style: TextStyle(
                  fontWeight: .bold,
                  fontSize: 20,
                  color: Color(0xff54408C),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 320,
            height: 320,
            child: PageView.builder(
              onPageChanged: (value) {
                setState(() {
                  currentindex = value;
                });
              },
              controller: _controller,
              itemCount: datalist.length,
              itemBuilder: (context, index) {
                final item = datalist[index];
                return Image.asset(item.imageUrl);
              },
            ),
          ),

          Text(
            datalist[currentindex].title,
            style: TextStyle(fontSize: 28, fontWeight: .bold),
            textAlign: .center,
          ),

          Text(
            datalist[currentindex].desc,
            textAlign: .center,
            style: TextStyle(fontSize: 18),
            maxLines: 3,
            softWrap: true,
          ),

          DotsIndicator(
            dotsCount: datalist.length,
            position: currentindex.toDouble(),
            decorator: DotsDecorator(
              size: const Size.square(9.0),
              activeSize: const Size(18.0, 9.0),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.0),
              ),
            ),
          ),

          Center(
            child: MaterialButton(
              onPressed: () {
                if (currentindex < datalist.length - 1) {
                 _controller.nextPage(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                } else {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                    (route) => false,
                  );
                }
              },
              child: Container(
                width: 370,
                height: 56,
                decoration: BoxDecoration(
                  color: Color(0xff54408C),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    currentindex != 2 ? "Continue" : "Get Started",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
