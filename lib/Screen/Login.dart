import 'package:flutter/material.dart';
import 'package:randomuser/Screen/Home.dart';
//import 'package:randomuser/Screen/SignUp.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {

  final  _emailController=TextEditingController();
  final _passwordController=TextEditingController();
  final _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
          leading: Icon(Icons.menu,size: 30,),

          title: Center(
            child: Text("Login",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),
                   ),
          ),

  actions: [Icon(Icons.settings,size: 30,)],

       ),



       // part of bady
        body: SafeArea(
          child:Column(
            children: [
              Padding(padding: EdgeInsets.all(15)),
                 SizedBox(height: 30,),
              Center(child: Image.asset('assets/w5.jpg')),
                SizedBox(height: 40,),
              
              Form(
                key: _formKey,
               child:Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextFormField(
                      validator: (value) {
                        if(value==null||value.isEmpty){
                          return"please enter invalad Email";
                        }
                        if(!value.contains("@gmail.com"))return "invalid email";
                        return null;
                      },
                     decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),

                      ),

                      hintText: "Email",
                      suffixIcon: Icon(Icons.email_outlined),

                     ),
                     controller: _emailController,
                    ),
                  ),

//-------------------------------------------------------------------------------------

                SizedBox(height: 20,),

                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextFormField(
                      validator: (value) {
                        if(value==null||value.isEmpty){
                          return"please enter invalad password";
                        }
                         if(!value.contains("123456"))return "invalid password";
                        return null;
                      },
                     decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),

                      ),

                      hintText: "password",
                      suffixIcon: Icon(Icons.visibility_off_outlined),
                      

                     ),
                     controller: _passwordController,
                    ),
                  ),

//------------------------------------------------------------------------
                  ElevatedButton(onPressed: (){

                    if(_formKey.currentState!.validate()){
                            Navigator.pushReplacement(context, MaterialPageRoute(builder:(context)=>HomeScreen()));
                    }
               
                  },

                  style: ElevatedButton.styleFrom(
                   backgroundColor: const Color.fromARGB(255, 250, 241, 241),
                    fixedSize: Size(300, 40),
                  ),
                  
                   child: Text("Login")),
                    
                  
                ],
               ) ,
                
                ),

           //--------------------------------------------------------
             SizedBox(height: 15,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           Text("Dont have an Accont?",style: TextStyle(color: Colors.black,fontSize: 15),),
                         TextButton(onPressed: (){
                            Navigator.pop(context);
                         },
                          child: Text("Register",style: TextStyle(color: Colors.blue),))
                        ],
                      ),

            ],
          ) ,
          ),



    );
  }
}













//  // Ms/Mahmude
// class BNB extends StatefulWidget {
//   const BNB({super.key});

//   @override
//   State<BNB> createState() => _BNBState();
// }

// class _BNBState extends State<BNB> {
//   List<Widget>pages=[HomeScreen(),LoginScreen(),SignupScreen()];
//       int x=0;

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       body:pages[x] ,

//       // bottom
//    bottomNavigationBar: BottomNavigationBar(
    
//        onTap: (index) {
//         setState(() {
//           x=index;
//         });
        
//         },

//     // type: BottomNavigationBarType.fixed,
//     type: BottomNavigationBarType.shifting, //icon هنا بياخذ اللون الل انا حطاه على ال 
//      // currentIndex: 2,   //  وانا بغير فيه بى ايدى indexوكمان بنمشى بى personدى علسان يتحرك ويقف على 
//         currentIndex: x,

//     items: [
//       BottomNavigationBarItem(icon:Icon(Icons.home) ,label:"home",backgroundColor: Colors.pink),
//       BottomNavigationBarItem(icon:Icon(Icons.person) ,label: "person",backgroundColor: Colors.orangeAccent),
//       BottomNavigationBarItem(icon:Icon(Icons.search) ,label: "search",backgroundColor: Colors.purple),
//       BottomNavigationBarItem(icon:Icon(Icons.settings) ,label: "Setting",backgroundColor: Colors.green),

     
//     ]
//     ),

//     );
//   }
// }













