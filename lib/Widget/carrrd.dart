import 'package:flutter/material.dart';
//بتحكم فى الشكل اللى هيظهر 
class carrd extends StatelessWidget {
  final String title;
  final String subtitl;
  final String image;
   final VoidCallback ontapp;
   
  const carrd({super.key,required this.title,required this.subtitl,required,required this.image, required this.ontapp,});
   
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GestureDetector
      (
        onTap:ontapp ,
        child: Container(
      
            // width: 180,
            //  height:  180,
              
                   decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                     color: const Color.fromARGB(255, 252, 252, 252),
                     boxShadow:[
                      BoxShadow(
                      offset: Offset(1,1),
                      color: const Color.fromARGB(255, 109, 108, 108),
                      blurRadius: 4,
      
                      
                     )] 
                 
                   ),
               // fit: BoxFit.cover =>علشان الصوره تاخد المساحه الكامله 
                   clipBehavior: Clip.hardEdge, // دى علشان 
                 child: Column(
                 //  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: Image.asset(image,fit: BoxFit.cover,   ),
                    ),
                      SizedBox(height:15 ,),
                    Center(child: Text(title,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black),)),
                     SizedBox(height:8 ,),
                      Center(child: Text(subtitl)), 
                   
      
      
      
                    
                  ],
      
                 ), 
        
      
      
      ),
      ),
    );
  }
}