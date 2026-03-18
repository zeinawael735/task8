import 'package:flutter/material.dart';
import 'package:task8/notificationScreen.dart';

class Cartscreen extends StatefulWidget {
  const Cartscreen({super.key});

  @override
  State<Cartscreen> createState() => _CartscreenState();
}
int counter1=0;
int counter2=0;
double price1=20.99;
double price2=27.12;
class _CartscreenState extends State<Cartscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Cart",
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
      ),
      body: Column(

        children: [
          SizedBox(height: 20,),
          Center(

            child: Container(
              width: 400,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0xffCCCCCC)),
              ),
              child: Row(
                children: [
                  ClipRRect(borderRadius: BorderRadius.circular(10)
                      ,child: Image.asset("assets/images/Bright.png",fit: BoxFit.contain,width: 120,height: 100,)),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Row(
                          children: [
                            Text("Regular Fit Slogan",style: TextStyle(fontSize: 17,fontWeight: .bold,color: Colors.black)),
                            SizedBox(width: 95,),
                            Image.asset("assets/images/bin.png"),
                          ],
                        ),
                      ),
                      SizedBox(height: 30,),
                      Row(
                        children: [
                          Text("\$ 20.99",style: TextStyle(fontSize: 18,fontWeight: .bold,color: Colors.black)),
                          SizedBox(width: 80,),
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Row(mainAxisAlignment: .center,
                              children: [
                                IconButton(onPressed: (){
                                  setState(() {
                                    if(counter1>0){
                                      counter1--;
                                    }
                                  });
                                }, icon:Image.asset("assets/images/Minus.png")),
                                 Text("$counter1",style: TextStyle(fontWeight: .bold,fontSize: 15,color: Colors.black),),
                                IconButton(onPressed: (){
                                  setState(() {
                                    counter1++;
                                  });
                                }, icon:Image.asset("assets/images/Plus.png")),
                              ],
                            ),
                          )


                        ],
                      )
                    ],
                  )

                ],
              ),
            ),
          ), SizedBox(height: 20,),
          Center(

            child: Container(
              width: 400,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0xffCCCCCC)),
              ),
              child: Row(
                children: [
                  ClipRRect(borderRadius: BorderRadius.circular(10)
                      ,child: Image.asset("assets/images/whereareu.png",fit: BoxFit.contain,width: 120,height: 100,)),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Row(
                          children: [
                            Text("where are you",style: TextStyle(fontSize: 17,fontWeight: .bold,color: Colors.black)),
                            SizedBox(width: 130,),
                            Image.asset("assets/images/bin.png"),
                          ],
                        ),
                      ),
                      SizedBox(height: 30,),
                      Row(
                        children: [
                          Text("\$ 27.12",style: TextStyle(fontSize: 18,fontWeight: .bold,color: Colors.black)),
                          SizedBox(width: 80,),
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Row(mainAxisAlignment: .center,
                              children: [
                                IconButton(onPressed: (){
                                  setState(() {
                                    if(counter2>0){
                                      counter2--;
                                    }
                                  });
                                }, icon:Image.asset("assets/images/Minus.png")),
                                Text("$counter2",style: TextStyle(fontWeight: .bold,fontSize: 15,color: Colors.black),),
                                IconButton(onPressed: (){
                                  setState(() {
                                    counter2++;
                                  });
                                }, icon:Image.asset("assets/images/Plus.png")),
                              ],
                            ),
                          )


                        ],
                      )
                    ],
                  )

                ],
              ),
            ),
          ),
          SizedBox(height: 20,),
          Row(mainAxisAlignment: .spaceEvenly,
            spacing: 220,
            children: [
            Text("Sub-total",style: TextStyle(color: Colors.grey,fontSize: 20),),
            Text("\$ ${(price1*counter1)+(price2*counter2)}",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),),

          ],),
          SizedBox(height: 17,),
          Row(mainAxisAlignment: .spaceEvenly,
            spacing: 220,
            children: [
              Text("VAT (%)",style: TextStyle(color: Colors.grey,fontSize: 20,)),
              Text("\$ 0.00",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),),

            ],),
          SizedBox(height: 17,),
          Row(mainAxisAlignment: .spaceEvenly,
            spacing: 210,
            children: [
              Text("Shipping fee",style: TextStyle(color: Colors.grey,fontSize: 20,)),
              Text("\$ 30",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),),

            ],),
          SizedBox(height: 17,),
          Divider(
            thickness: 2,
            indent: 13,
            endIndent: 13,
          ),SizedBox(height: 17,),
          Row(mainAxisAlignment: .spaceEvenly,
            spacing: 250,
            children: [
              Text("Total",style: TextStyle(color: Colors.black,fontSize: 20,)),
              Text(counter1==0&&counter2==0?
                "\$${(price1*counter1)+(price2*counter2)}":"\$${((price1*counter1)+(price2*counter2)+30).toStringAsFixed(2)}",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),),

            ],),
          SizedBox(height: 25,),
          SizedBox(width: 290,height: 50,
            child: ElevatedButton(style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black
            ),
                onPressed: (){}, child: Row(mainAxisAlignment: .center,
              children: [Text("Go To Checkout",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: .w400)),Icon(Icons.arrow_forward,color: Colors.white,)],)),
          )
        ],
      ),
    );
  }
}
