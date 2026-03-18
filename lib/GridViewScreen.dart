import 'package:flutter/material.dart';
class model {
String imageUrl;
String title;
String price;

model({required this.imageUrl, required this.title, required this.price});
}

class GridviewScreen
    extends StatefulWidget {
  const GridviewScreen({super.key});

  @override
  State<GridviewScreen> createState() => _GridviewState();
}

class _GridviewState extends State<GridviewScreen> {
  List<model>books=[
    model(imageUrl: "assets/images/Frame (13).png", title: "The Da vinci Code", price: "\$19.99"),
    model(imageUrl: "assets/images/Frame (14).png", title: "Carrie Fisher", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (15).png", title: "The Good Sister", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (16).png", title: "The Waiting", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (17).png", title: "Where Are You", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (18).png", title: "Bright Young Women", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (13).png", title: "The Da vinci Code", price: "\$19.99"),
    model(imageUrl: "assets/images/Frame (14).png", title: "Carrie Fisher", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (15).png", title: "The Good Sister", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (16).png", title: "The Waiting", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (17).png", title: "Where Are You", price: "\$27.12"),
    model(imageUrl: "assets/images/Frame (18).png", title: "Bright Young Women", price: "\$27.12")
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(itemCount: books.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 6,mainAxisSpacing: 6,childAspectRatio: 0.85), itemBuilder: (context, index) {
          final item =books[index];
          return Column(
            crossAxisAlignment: .start,
            children: [



                 Expanded(
                   child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(item.imageUrl,fit: BoxFit.contain,width: double.infinity,),
                                   ),
                 ),



              SizedBox(height: 8,),
              Text(item.title,style: TextStyle(fontWeight: .bold,fontSize: 17,color: Colors.black),),
              SizedBox(height: 4,),
              Text(item.price,style: TextStyle(fontWeight: .bold,fontSize: 15,color: Colors.deepPurple),),


            ],
          );
        },),
      )
    );
  }
}
