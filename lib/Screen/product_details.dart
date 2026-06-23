import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:randomuser/model/productmodel.dart';

class ProductDetails extends StatelessWidget {
  final Appuser product;
  const ProductDetails({super.key,required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       
        title:Text(product.title,textAlign: TextAlign.center,
        style: TextStyle(color: CupertinoColors.activeGreen),  ),

        centerTitle: true,
      ),
         body: ListView(
          children: [
            Image.asset(product.imageUrl,width: double.infinity,),
            SizedBox(height:10,),
            Center(child: Text(product.title,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
            SizedBox(height: 8,),
            Center(child: Text(product.subtitl)),
             SizedBox(height: 8,),
            Center(child: Text(product.descraption)),

          ],
         ),


    );
  }
}