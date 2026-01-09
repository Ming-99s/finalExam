import 'package:final_exam/models/restaurantComment.dart';
import 'package:flutter/material.dart';

class Restaurantcommentcard extends StatelessWidget {
  const Restaurantcommentcard({super.key,required this.comment});
  final Comment comment;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(57, 158, 158, 158),
        borderRadius: BorderRadius.circular(10)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(comment.feedback),
          Text(comment.star.toString())
        ],
      ),
    );
  }
}