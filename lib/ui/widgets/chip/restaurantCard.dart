import 'package:flutter/material.dart';
import './stars_chip.dart';
import './restaurant_type_chip.dart';
import '../../../models/restaurant.dart';

class Restaurantcard extends StatelessWidget {
  const Restaurantcard({super.key,required this.onTap,required this.restaurant,});
  final void Function() onTap;
  final Restaurant restaurant;



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromARGB(37, 158, 158, 158),
        ),
        margin: EdgeInsets.symmetric(vertical: 5),
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(restaurant.name, style: TextStyle(fontSize: 25)),
            Row(
              children: [StarsChip(restaurant:restaurant,), SizedBox(width: 10), RestaurantTypeChip(restaurant: restaurant,)],
            ),
          ],
        ),
      ),
    );
  }
}
