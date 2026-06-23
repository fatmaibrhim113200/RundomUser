import 'package:flutter/material.dart';
import 'package:randomuser/Screen/Home.dart';
import 'package:provider/provider.dart';
import 'package:randomuser/Screen/SignUp.dart';
// import 'package:randomuser/Screen/Login.dart';
import 'package:randomuser/providers/project_provider.dart';


void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (context)=>productmodel(),
    child:MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupScreen(),
    ),
     
    
    );
  }
}