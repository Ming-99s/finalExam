import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/chip/restaurantCard.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;



  @override
  Widget build(BuildContext context) {

    List<Restaurant> disaplyRestuarants = isChecked ? widget.restaurants.where((r)=> r.type.name.toLowerCase().contains('khmer')).toList() :
    widget.restaurants;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (bool? newValue) {
                    setState(() {
                      isChecked = newValue!;
                    });
                  },
                ),
                Text('show only khmer'),
              ],
            ),

            Expanded(
              child: ListView.builder(
                itemCount: disaplyRestuarants.length,
                itemBuilder: (context, index) => Restaurantcard(
                  onTap:()=> Navigator.push(context,MaterialPageRoute(builder: (context) => RestaurantCommentsView(restaurant: disaplyRestuarants[index],newComment: (comment) => {
                    setState(() {
                      disaplyRestuarants[index].comment ??=[];
                      disaplyRestuarants[index].comment!.add(comment);
                    })
                  },)),),
                  restaurant: disaplyRestuarants[index],
                ),
              ),
            ),
          ],
        ),
      ), // YOUR CODE
    );
  }
}
