import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/AppColors.dart';
import 'package:food_delivery_app/widgets/MyText.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset('assets/images/empty favourite.png',width: 200,height: 150,)),
          SizedBox(height: 20,),
          MyText(text: 'No item in favourite', size: 20 ,color: AppColors().black,weight:FontWeight.bold )
        ],
      ),
    );
  }
}
