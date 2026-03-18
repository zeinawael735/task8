import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController controller = TextEditingController();

  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();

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
              padding: const EdgeInsets.only(right: 250, bottom: 9.0),
              child: Text(
                "Sign Up",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: .bold,
                  fontSize: 35,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 60, bottom: 40),
              child: Text(
                "Create account and choose favorite menu",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: .bold,
                  fontSize: 17,
                ),
              ),

            ),
            Padding(
              padding: const EdgeInsets.only(right: 340),
              child: Text("Name",style: TextStyle(fontSize: 17,fontWeight: .bold,color: Colors.black),),
            ),
            TextFormField(
              validator: (val) => val!.length <8? "invalid": null,
              controller: controller2,
              decoration: InputDecoration(
                fillColor: Colors.grey,

                hintText: "Your name",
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
            ),SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(right: 340),
              child: Text("Email",style: TextStyle(fontSize: 17,fontWeight: .bold,color: Colors.black),),
            ),
            TextFormField(
              validator: (value) => EmailValidator(value!).isValidEmail() ? null : "Invalid",
              controller: controller,
              decoration: InputDecoration(
                fillColor: Colors.grey,

                hintText: "Your email",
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
              padding: const EdgeInsets.only(right: 320),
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

                hintText: "Your password",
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
            SizedBox(height: 40),

            MaterialButton(
              onPressed: () {
                if (key.currentState!.validate()) {
                 Navigator.pop(context);
                }
              },
              child: Container(
                width: 400,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.deepPurple,
                ),
                child: Center(
                  child: Text(
                    "Register",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),



            SizedBox(height: 20),
            Row(
              mainAxisAlignment: .center,
              children: [
                Text(
                  "Have an account?",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: .bold,
                    color: Colors.grey,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Sign in",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: .bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 170),
            Text("By clicking Register, you agree to our ",style: TextStyle(color: Colors.grey,fontWeight: .bold),),
            Text("Terms and Data Policy.",style: TextStyle(color: Colors.deepPurple,fontWeight: .bold))
          ],
        ),
      ),
    );
  }
}

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}