import 'dart:math';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:task8/CartScreen.dart';
import 'package:task8/CategoryScreen.dart';
import 'package:task8/loginScreen.dart';
import 'package:task8/notificationScreen.dart';

class model {
  String imageUrl;
  String title;
  String price;

  model({required this.imageUrl, required this.title, required this.price});
}
class model2{
  String imageUrl;
  String title;
  String subtitle;
  model2({
    required this.imageUrl,
    required this.title,
    required this.subtitle
});
}

class homeScreen extends StatefulWidget {
  const homeScreen({super.key});

  @override
  State<homeScreen> createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {
  List<model> objects = [
    model(
      imageUrl: "assets/images/kiterunner.png",
      title: "The kite Runner",
      price: "14.99",
    ),
    model(
      imageUrl: "assets/images/giving.png",
      title: "The kite Runner",
      price: "20.99",
    ),
    model(
      imageUrl: "assets/images/war.png",
      title: "The kite Runner",
      price: "14.99",
    ),
    model(
      imageUrl: "assets/images/kiterunner.png",
      title: "The kite Runner",
      price: "14.99",
    ),
    model(
      imageUrl: "assets/images/giving.png",
      title: "The kite Runner",
      price: "20.99",
    ),
    model(
      imageUrl: "assets/images/war.png",
      title: "The kite Runner",
      price: "14.99",
    ),

  ];
  List<model2>objects2=[
    model2(imageUrl: "assets/images/1stman.png", title:"John Freeman", subtitle: "Writer"),
    model2(imageUrl: "assets/images/2ndman.png", title: "Richard Perston", subtitle:"Writer"),
    model2(imageUrl: "assets/images/3rdman.png", title: "Abraham ", subtitle:"Novelist"),

    model2(imageUrl: "assets/images/1stman.png", title:"John Freeman", subtitle: "Writer"),
    model2(imageUrl: "assets/images/2ndman.png", title: "Richard Perston", subtitle:"Writer"),
    model2(imageUrl: "assets/images/3rdman.png", title: "Abraham ", subtitle:"Novelist"),
  ];
  List<String>images2=[
    "assets/images/warehouse.png",
    "assets/images/kuromi.png",
    "assets/images/goodday2.png",
    "assets/images/crane.png",
    "assets/images/warehouse.png",
    "assets/images/kuromi.png",
    "assets/images/goodday2.png",
    "assets/images/crane.png"
  ];

  List<String> image = [
    "assets/images/Frame (5).png",
    "assets/images/Frame (5).png",
    "assets/images/Frame (5).png",
  ];


  @override
  int selectedindex = 0;
  int currentindex = 0;
  double calculatedprice=0;

  List<int> counts = [];
  void initState() {
    super.initState();
    counts = List.generate(objects.length, (index) => 0);
  }

  late List<Widget> listitem = [

    Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [SizedBox(height: 60,),
                Row(mainAxisAlignment: .spaceEvenly,
                children: [Image.asset("assets/icons/search-normal.png"),
                  SizedBox(width: 65,),
                  Text(
                    "Home",
                    style: TextStyle(
                      fontWeight: .bold,
                      fontSize: 25,
                      color: Colors.black,
                    ),

                  ),SizedBox(width: 65,),IconButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Notificationscreen()),
                      );
                    },
                    icon: Image.asset(
                      "assets/icons/Bell-Outline@2x.png",
                      height: 32,
                      width: 32,
                    ),
                  ),
                ],
              ),
                CarouselSlider(
                  items: image.map((e) => Image.asset(e)).toList(),
                  options: CarouselOptions(
                    height: 150,
                    aspectRatio: 16 / 9,
                    viewportFraction: 0.8,
                    initialPage: 0,
                    enableInfiniteScroll: true,
                    reverse: false,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 3),
                    autoPlayAnimationDuration: Duration(milliseconds: 800),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.3,
                    onPageChanged: (index, reason) => setState(() {
                      currentindex = index;
                    }),
                    scrollDirection: Axis.horizontal,
                  ),
                ),
                DotsIndicator(
                  dotsCount: image.length,
                  position: currentindex.toDouble(),
                  decorator: DotsDecorator(
                    size: const Size.square(9.0),
                    activeSize: const Size(18.0, 9.0),
                    activeShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                ),
                      Row(
                        mainAxisAlignment: .center,
                        children: [
                          Text(
                            "Top of Week",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: .bold,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(width: 220),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "See all",
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: .bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                         SizedBox(height: 200,
                           child: ListView.separated(
                             padding: EdgeInsets.zero,
                            scrollDirection: Axis.horizontal,
                             itemCount: objects.length,
                            itemBuilder: ( context,  index) {
                              final item = objects[index];

                              return
                                   MaterialButton(
                                     padding: EdgeInsets.zero,
                                     height: 95,
                                     onPressed: (){
                                       showBottomSheet(context: context, builder:(context) {
                                         return StatefulBuilder(builder: (context, setState) {
                                           return Container(
                                             height: 700,

                                             child: Column(
                                               children: [
                                                 SizedBox(height: 30,),
                                                 Center(
                                                   child: Container(
                                                       width: 250,
                                                       height: 330,
                                                       child: Image.asset(item.imageUrl,fit: BoxFit.fill,)
                                                   ),
                                                 ),
                                                 Column(
                                                   crossAxisAlignment: .start,
                                                   children: [
                                                     ListTile(
                                                       title:  Text("The Kite Runner",style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize: 20),),
                                                       trailing:Image.asset("assets/icons/Love-Fill.png") ,
                                                     ),
                                                     SizedBox(height: 10,),
                                                     Padding(
                                                       padding: const EdgeInsets.only(left: 20),
                                                       child: Image.asset("assets/images/goodday.png"),
                                                     ),
                                                     SizedBox(height: 10,),
                                                     Padding(
                                                       padding: const EdgeInsets.only(left: 20),
                                                       child: Text("Lorem ipsum dolor sit amet, consectetur \nadipiscing elit. Viverra dignissim ac ac ac. Nibh et\n sed ac, eget malesuada.",style: TextStyle(color: Colors.grey,fontSize: 15),),
                                                     ),
                                                     Padding(
                                                       padding: const EdgeInsets.only(left: 20),
                                                       child: Text("Review",style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize: 20),),
                                                     ),
                                                     SizedBox(height: 10,),
                                                     Padding(
                                                       padding: const EdgeInsets.only(left: 20),
                                                       child: Image.asset("assets/images/stars.png"),
                                                     ),
                                                     SizedBox(height: 6,),
                                                     Padding(
                                                       padding: const EdgeInsets.only(left: 18,bottom: 9),
                                                       child: Row(
                                                         children: [
                                                           Container(
                                                             width: 125,
                                                             height: 35,
                                                             decoration: BoxDecoration(color: Color(0xffFAFAFA),borderRadius: BorderRadius.circular(15)),
                                                             child: Row(
                                                               mainAxisAlignment: .spaceEvenly,

                                                               children: [

                                                                 CircleAvatar(

                                                                   radius: 18,
                                                                   child:IconButton(onPressed: (){
                                                                     setState(() {
                                                                       if(counts[index]>0){
                                                                         counts[index]--;
                                                                       }
                                                                     });
                                                                   }, icon: Center(child: Icon(Icons.remove,color: Colors.black,)),),




                                                                 ),
                                                                 Text("${counts[index]}",style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize: 15),),
                                                                 CircleAvatar(
                                                                   backgroundColor: Color(0xff54408C),
                                                                   radius: 18,
                                                                   child:IconButton(onPressed: (){
                                                                     setState(() {
                                                                       counts[index]++;
                                                                     });
                                                                   }, icon: Center(child: Icon(Icons.add,color: Colors.white)),),

                                                                 ),


                                                               ],
                                                             ),
                                                           ),
                                                           SizedBox(width: 10,),
                                                           TextButton(onPressed: (){}, child: Text("\$${(counts[index]*double.parse(item.price)).toStringAsFixed(2)}"))



                                                         ],
                                                       ),
                                                     ),
                                                     Row(
                                                       mainAxisAlignment: .spaceEvenly,
                                                       children: [
                                                         SizedBox( width: 210,height: 50
                                                           ,child: ElevatedButton(onPressed: (){},
                                                             style: ElevatedButton.styleFrom(
                                                                 backgroundColor: Color(0xff54408C)),
                                                               child:Text("Continue Shopping",style: TextStyle(fontSize: 15,fontWeight: .bold,color:Colors.white ),)),
                                                         ),
                                                         SizedBox(width: 150,height: 50,
                                                           child: ElevatedButton(

                                                               onPressed: (){},

                                                               child: Text("View Cart",style: TextStyle(fontSize: 15,fontWeight: .bold,color:Colors.grey ),)),
                                                         ),
                                                       ],
                                                     )

                                                   ],
                                                 )
                                               ],
                                             ),
                                           );
                                         },);
                                       },);
                                     },
                                     child: Container(

                                      width: 140,
                                      child: Column(
                                        children: [
                                          Image.asset(item.imageUrl),

                                             Text(
                                              item.title,
                                              style: TextStyle(
                                                fontWeight: .bold,
                                                fontSize: 15,
                                                color: Colors.black,
                                              ),
                                            ),
                                             Text(
                                              "\$${item.price}",
                                              style: TextStyle(
                                                color: Colors.deepPurple,
                                                fontSize: 15,
                                                fontWeight: .bold,
                                              ),
                                            ),

                                        ],
                                      ),
                                                               ),
                                   );


                            },
                            separatorBuilder: ( context,  index) {

                              return SizedBox(width: 0,);
                            },

                                           ),
                         ), Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "Best Vendors",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: .bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(width: 220),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "See all",
                        style: TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: .bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5,),
                SizedBox(height: 80,

                  child: ListView.separated(
                      itemCount: images2.length,
                       scrollDirection: Axis.horizontal,

                       itemBuilder: (context, index) {


                    final item2=images2[index];

                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9)
                      ),


                      width: 90,
                      height: 80,
                      child: Image.asset(item2),
                    );
                  }, separatorBuilder: (context, index) {
                    return SizedBox(width: 5,);
                  },
                )

                ),Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "Authors",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: .bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(width: 265),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "See all",
                        style: TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: .bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 165,

                    child: ListView.separated(
                      itemCount: objects2.length,
                      scrollDirection: Axis.horizontal,

                      itemBuilder: (context, index) {


                        final item3=objects2[index];

                        return Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9)
                          ),


                          width: 117,
                          height: 80,
                          child: Column(
                            children: [
                              Image.asset(item3.imageUrl),
                              Text(
                                item3.title,
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 15,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                item3.subtitle,
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                  fontWeight: .bold,
                                ),
                              ),

                            ],
                          ),
                        );
                      }, separatorBuilder: (context, index) {
                      return SizedBox(width: 5,);
                    },
                    )

                ),
              ],
            ),
          ),
        ),
      ],
    ),





    Categoryscreen(),
    Cartscreen(),
    Column(

      children: [
      SizedBox(height: 65,),
      Center(
        child: Text(
          "Profile",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 25,
            color: Colors.black,
          ),
        ),
      ),
        SizedBox(height: 20,),
        Divider(
          thickness: 2,

        ),
  SizedBox(height: 15,),
  ListTile(
  leading:  CircleAvatar(
  radius: 30,
  child: Image.asset("assets/images/angry.png")
  ),
  title: Text(
  "John Doe",
  style: TextStyle(fontWeight: .bold,color: Colors.black,fontSize: 20),
  ),
  subtitle: Text(
    "(+1) 234 567 890",
    style: TextStyle(fontWeight: .bold,color: Colors.grey,fontSize: 15),
  ),
  trailing: TextButton(onPressed: (){
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => Loginscreen(),), (route) => false,);
  }, child:Text(
    "Logout",
    style: TextStyle(fontWeight: .bold,color: Colors.red,fontSize: 20),
  ), )
  ),
        SizedBox(height: 15,),
        Divider(
          thickness: 2,

        ),
        ListTile(
            leading:  CircleAvatar(
                radius: 25,
                child: Image.asset("assets/icons/Profilepurple.png")
            ),
            title: Text(
              "My Account",
              style: TextStyle(fontWeight: .bold,color: Colors.black,fontSize: 20),
            ),
            
            trailing: Image.asset("assets/images/Property 1=Chevron Right.png")
        ),SizedBox(height: 15,),
        ListTile(
            leading:  CircleAvatar(
                radius: 25,
                child: Image.asset("assets/icons/Location.png")
            ),
            title: Text(
              "Address",
              style: TextStyle(fontWeight: .bold,color: Colors.black,fontSize: 20),
            ),

            trailing: Image.asset("assets/images/Property 1=Chevron Right.png")
        ),SizedBox(height: 15,),
        ListTile(
            leading:  CircleAvatar(
                radius: 25,
                child: Image.asset("assets/icons/Fire.png")
            ),
            title: Text(
              "Offers & Promos",
              style: TextStyle(fontWeight: .bold,color: Colors.black,fontSize: 20),
            ),

            trailing: Image.asset("assets/images/Property 1=Chevron Right.png")
        ),SizedBox(height: 15,), ListTile(
            leading:  CircleAvatar(
                radius: 25,
                child: Image.asset("assets/icons/Heart.png")
            ),
            title: Text(
              "Your Favorites",
              style: TextStyle(fontWeight: .bold,color: Colors.black,fontSize: 20),
            ),

            trailing: Image.asset("assets/images/Property 1=Chevron Right.png")
        ),SizedBox(height: 15,), ListTile(
            leading:  CircleAvatar(
                radius: 25,
                child: Image.asset("assets/icons/Document.png")
            ),
            title: Text(
              "Order History",
              style: TextStyle(fontWeight: .bold,color: Colors.black,fontSize: 20),
            ),

            trailing: Image.asset("assets/images/Property 1=Chevron Right.png")
        ), SizedBox(height: 15,),ListTile(
            leading:  CircleAvatar(
                radius: 25,
                child: Image.asset("assets/icons/Chat.png")
            ),
            title: Text(
              "Help Center",
              style: TextStyle(fontWeight: .bold,color: Colors.black,fontSize: 20),
            ),

            trailing: Image.asset("assets/images/Property 1=Chevron Right.png")
        ),




      ] ),
  ];
  Widget build(BuildContext context) {
    return Scaffold(


      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedindex,
        onTap: (val) {
          setState(() {
            selectedindex = val;
          });
        },
        unselectedLabelStyle: TextStyle(color: Colors.grey),
        unselectedItemColor: Colors.grey,
        selectedItemColor: Color(0xff54408C),

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body:  listitem[selectedindex],
     


    );
  }
}
