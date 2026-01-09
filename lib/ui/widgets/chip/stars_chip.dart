// Widget to disaply a restaurant stars chip
import 'package:final_exam/models/restaurant.dart';
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  const StarsChip({super.key,required this.restaurant});
  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      decoration: BoxDecoration(
        
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(10),
      ),

      child: Row(
        children: [
          Icon(Icons.rate_review),
          Text(restaurant.comment == null ? '0' : restaurant.findAvg(restaurant).toString())
        ],
      )
      );
  }
}