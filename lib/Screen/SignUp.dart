import 'package:flutter/material.dart';
import 'package:randomuser/Screen/Login.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final  _emailController=TextEditingController();
  final _passwordController=TextEditingController();
  final _NameController=TextEditingController();
  final _formKey=GlobalKey<FormState>();

  bool obsecutee= true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
          leading: Icon(Icons.menu,size: 30,),

          title: Center(
            child: Text("SignUp",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),
                   ),
          ),

  actions: [Icon(Icons.settings,size: 30,)],

       ),



       // part of bady
        body: SafeArea(
          child:Column(
            children: [
              
              
              Form(
                key: _formKey,
               child:Column(
                children: [

                   SizedBox(height: 20,),

                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextFormField(
                      validator: (value) {
                        if(value==null||value.isEmpty){
                          return"please enter invalad password";
                        }
                        return null;
                      },
                   
                     decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),

                      ),

                      hintText: "Name",
                    
                      suffixIcon:Icon(Icons.person)
                     
                      
                     

                     ),
                     controller: _NameController,
                    ),
                  ),


        //---------------------------Email     ----------------------------------------------


                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextFormField(
                      validator: (value) {
                        if(value==null||value.isEmpty){
                          return"please enter invalad Email";
                        }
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

//--------------------------- password   ----------------------------------------------------------

                SizedBox(height: 20,),

                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: TextFormField(
                      validator: (value) {
                        if(value==null||value.isEmpty){
                          return"please enter invalad password";
                        }
                        return null;
                      },
                      obscureText: obsecutee,

                     decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),

                      ),

                      hintText: "password",
                      suffixIcon: IconButton(onPressed: (){
                        setState(() {
                          obsecutee=!obsecutee;
                        });
                      },
                       icon:Icon(obsecutee?Icons.visibility_off:Icons.visibility)),

                     ),
                     controller: _passwordController,
                    ),
                  ),

//------------------------------------------------------------------------
                  ElevatedButton(onPressed: (){

                    if(_formKey.currentState!.validate()){
                            Navigator.push(context, MaterialPageRoute(builder:(context)=>LoginScreen()));
                    }
               
                  },

                  style: ElevatedButton.styleFrom(
                   backgroundColor: const Color.fromARGB(255, 250, 241, 241),
                    fixedSize: Size(300, 40),
                  ),
                  
                   child: Text("Sigin Up")),
                    
                  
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
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                         },
                          child: Text("Login",style: TextStyle(color: Colors.blue),))
                        ],
                      ),

            ],
          ) ,
          ),



    );
  }
}