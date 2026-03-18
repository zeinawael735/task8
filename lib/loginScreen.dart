import 'package:flutter/material.dart';
import 'package:task8/homeScreen.dart';
import 'package:task8/signUp.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  TextEditingController controller = TextEditingController();

  TextEditingController controller1 = TextEditingController();

  bool m = true;
  GlobalKey<FormState> key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: key,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 120, bottom: 9.0),
              child: Text(
                "Welcome Back👋",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: .bold,
                  fontSize: 35,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 220.0, bottom: 40),
              child: Text(
                "Sign to your account",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: .bold,
                  fontSize: 17,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 340),
              child: Text("Email",style: TextStyle(fontSize: 17,fontWeight: .bold,color: Colors.black),),
            ),
            TextFormField(
              validator: (value) => EmailValidator(value!).isValidEmail() ? null : "Invalid",
              controller: controller,
              decoration: InputDecoration(
                fillColor: Colors.grey,

                hintText: "Your Email",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.red),
                ),
                enabled: true,
              ),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(right: 310),
              child: Text("Password",style: TextStyle(fontSize: 17,fontWeight: .bold,color: Colors.black),),
            ),
            TextFormField(
              validator: (value) => value!.length < 8 ? "Invalid" : null,

              controller: controller1,
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      m = !m;
                    });
                  },
                  icon: m
                      ? Icon(Icons.visibility)
                      : Icon(Icons.visibility_off_outlined),
                ),
                fillColor: Colors.grey,

                hintText: "Your Password",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.black),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.red),
                ),
                enabled: true,
              ),
              obscureText: m ? false : true,
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 250.0, bottom: 20.0),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(fontSize: 16, fontWeight: .bold),
                ),
              ),
            ),
            MaterialButton(
              onPressed: () {
                if (key.currentState!.validate()) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => homeScreen()),
                  );
                }
              },
              child: Container(
                width: 400,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.deepPurple,
                ),
                child: Center(
                  child: Text(
                    "LOGIN",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: .center,
              children: [
                Text(
                  "Don’t have an account?",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: .bold,
                    color: Colors.grey,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => Signup()),
                    );
                  },
                  child: Text(
                    "Sign up",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: .bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    thickness: 2,
                    color: Colors.grey,
                    endIndent: 10,
                    indent: 15,
                  ),
                ),
                Text(
                  "Or with",
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),
                Expanded(
                  child: Divider(
                    thickness: 2,
                    color: Colors.grey,
                    indent: 10,
                    endIndent: 15,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 400,
              height: 50,
              child: ElevatedButton(onPressed: (){}, child: Row(
                mainAxisAlignment: .center,
                children: [
                  Image.asset("assets/images/Google.png",height: 50.0,),
                   Text("Sign in with Google",style: TextStyle(fontWeight: .bold,fontSize: 15,color: Colors.black),)
                ],
              )),
            ),
            SizedBox(height: 20,),
            SizedBox(width: 400,
              height: 50,
              child: ElevatedButton(onPressed: (){}, child: Row(
                mainAxisAlignment: .center,
                children: [
                  Icon(Icons.apple,color: Colors.black,size: 25,),
                   SizedBox(width: 10,),
                   Text("Sign in with Apple",style: TextStyle(fontWeight: .bold,fontSize: 15,color: Colors.black),)
                ],
              )),
            )

          ],
        ),
      ),
    );;
  }
}


extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}