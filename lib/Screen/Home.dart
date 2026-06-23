import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:randomuser/Screen/product_details.dart';
import 'package:randomuser/Widget/carrrd.dart';
import 'package:randomuser/providers/project_provider.dart';
// import 'package:randomuser/Screen/Login.dart';
// import 'package:randomuser/Screen/SignUp.dart';
// import 'package:randomuser/Screen/bnb.dart';

 class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Itemm=context.watch<productmodel>().product;
    return Scaffold(
      
      
      appBar: AppBar(title: Center(child: Text("Projects",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.green),)),
          backgroundColor: const Color.fromARGB(255, 247, 241, 241)
      ),


      body:GridView.builder(
        itemCount: Itemm.length,
      

       
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2 ,mainAxisSpacing: 12,crossAxisSpacing: 12),
         itemBuilder: (context,i){
          final p=Itemm[i];

          return carrd(title:p.title, subtitl: p.subtitl, image: p.imageUrl,
           ontapp: (){
           Navigator.push(context,MaterialPageRoute(builder: (context)=>ProductDetails(product: p,)));
          });

         }
         
         ),
      
      






     
  

    
    );
  }
}


  // Grid View.builder => علشان اقدر 
  //gridDelegate: Coulmn بحدد فيها انا عايز كام 
// itemBuilder: index اللى انا هبعت بيه ال 
 //crossAxisCount :coulmnدى عدد ال 
//mainAxisSpacing ,crossAxisSpacing => pading بتدينى 
// itemCount :/length انا حددت ال 

   //GridView=> coulmn ,Row يبقى فيها 
//ListView=> 
 // i=> اللى انا لسه معرفاهindex 
        // context =>home علشان بقله انه انا واقفه فى صفحه ال 