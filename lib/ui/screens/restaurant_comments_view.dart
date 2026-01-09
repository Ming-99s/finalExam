// YOUR CODE
import 'package:final_exam/models/restaurantComment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurantCommentCard.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';
import '../../models/restaurant.dart';

class RestaurantCommentsView extends StatefulWidget {
  const RestaurantCommentsView({super.key, required this.restaurant,required this.newComment});
  final Restaurant restaurant;
  final Function(Comment comment) newComment;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void onCreate() async {
    final newComment = await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      builder: (BuildContext context) {
        return RestaurantCommentsForm();
      },
    );
    if (newComment != null) {
      setState(() {});
      widget.newComment(newComment);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: GestureDetector(
        onTap: onCreate,

        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color.fromARGB(255, 108, 218, 255),
          ),
          child: Icon(Icons.add),
        ),
      ),
      appBar: AppBar(),
      body: Column(
        children: [
          // header
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 108, 218, 255),
            ),
            child: Column(
              children: [
                Text(widget.restaurant.name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                Text(widget.restaurant.address,style: TextStyle(fontSize: 25),),
                Row(
                  children: [
                    RestaurantTypeChip(restaurant: widget.restaurant,),
                    SizedBox(width: 10,),
                    StarsChip(restaurant: widget.restaurant),
                  ],
                ),
              ],
            ),
          ),
          widget.restaurant.comment == null || widget.restaurant.comment!.isEmpty ?  Center(child: Text('No comment yet'),) :
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10),
              child: ListView.builder(
                itemCount: widget.restaurant.comment?.length ?? 0,
                itemBuilder: (context, index) => Restaurantcommentcard(
                  comment: widget.restaurant.comment![index],
                ),
              ),
            ),
          ),
          // ListView(),
        ],
      ),
    );
  }
}
