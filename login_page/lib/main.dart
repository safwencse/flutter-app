import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    String user = "";
    String pass = "";
    
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100),
          Text("Login"),
          TextField(
            onChanged: (value) {
              user = value;
              print(user); //test
            },
            decoration: InputDecoration(labelText: "username"),
          ),
          TextField(
            onChanged: (value) {
              pass = value;
            },
            decoration: InputDecoration(labelText: "password"),
          ),
          ElevatedButton(
            onPressed: () {
              if (user == "admin" && pass == "123") {
                print("ok");
              } else {
                print("non"); //erreur
              }
            },
            child: Text("login"),
          ),
        ],
      ),
    );
  }
}