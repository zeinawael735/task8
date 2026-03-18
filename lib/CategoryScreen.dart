import 'package:flutter/material.dart';
import 'package:task8/GridViewScreen.dart';
import 'package:task8/notificationScreen.dart';

class Categoryscreen extends StatefulWidget {
  const Categoryscreen({super.key});

  @override
  State<Categoryscreen> createState() => _CategoryscreenState();
}

class _CategoryscreenState extends State<Categoryscreen> {
  @override
  List<String>filters=[
    "All","Novels","Self Love","Science","Romantic",
    "All","Novels","Self Love","Science","Romantic"
  ];

  Widget build(BuildContext context) {

    return DefaultTabController(
      length: 8,
      child: Scaffold(
        appBar: AppBar(
          leading: Image.asset("assets/icons/search-normal.png"),
          title: Text(
            "Category",
            style: TextStyle(
              fontWeight: .bold,
              fontSize: 25,
              color: Colors.black,
            ),
          ),
          centerTitle: true,
          actions: [IconButton(
            onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => Notificationscreen(),));
            },
            icon: Image.asset(
              "assets/icons/Bell-Outline@2x.png",
              height: 32,
              width: 32,
            ),
          ),],
          bottom:TabBar(isScrollable: true,tabAlignment: .start,
              unselectedLabelColor: Colors.grey,
              labelColor: Colors.black,
              indicatorColor: Colors.black,
              indicatorWeight: 3

              ,tabs: [


            Tab(child: Text("All",style: TextStyle(fontSize: 17,fontWeight: .bold),),),
                Tab(child: Text("Novels",style: TextStyle(fontSize: 17,fontWeight: .bold),),),
                Tab(child: Text("Self Love",style: TextStyle(fontSize: 17,fontWeight: .bold),),),
                Tab(child: Text("Science",style: TextStyle(fontSize: 17,fontWeight: .bold),),),
                Tab(child: Text("Romantic",style: TextStyle(fontSize: 17,fontWeight: .bold),),),
                Tab(child: Text("All",style: TextStyle(fontSize: 17,fontWeight: .bold),),),
                Tab(child: Text("Novels",style: TextStyle(fontSize: 17,fontWeight: .bold),),),

          ]) ,
        ),body: TabBarView(children: [
          GridviewScreen(),
        GridviewScreen(),
        GridviewScreen(),
        GridviewScreen(),
        GridviewScreen(),
        GridviewScreen(),
        GridviewScreen(),
        GridviewScreen(),
      ]),
      ),
    );
  }
}
