// Widget to disaply a restaurant type chip
import 'package:final_exam/models/restaurant.dart';
import 'package:flutter/material.dart';
class RestaurantTypeChip extends StatelessWidget {
  const RestaurantTypeChip({super.key,required this.restaurant});
  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: restaurant.type.color
        
      ),
      child: Text(restaurant.type.name)
      );
  }
}