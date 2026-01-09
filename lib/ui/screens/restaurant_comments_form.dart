// YOUR CODE
import 'package:flutter/material.dart';
import '../../models/restaurantComment.dart';
import 'package:uuid/uuid.dart';

Uuid uuid = const Uuid();

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});
  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  static const List<int> rateData = [0,1,2,3,4,5];
  static const defualtDate = 0;
  String? errorTextshow;
  // Inputs
  final _commentController = TextEditingController();
  int _rateController = defualtDate ;

  void onComment() {
    String commentText = _commentController.text.trim();

    if(commentText.isEmpty){
      setState(() {
        errorTextshow = 'Enter your feedback';
      });
      return;
    }

    setState(() {
      errorTextshow = null;
    });
    Comment newComment = Comment(
      star: _rateController,
      feedback: _commentController.text
    );

    Navigator.pop<Comment>(context, newComment);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a Comment')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _commentController,
              maxLength: 50,
              decoration: InputDecoration(
                label: Text('Comment'),
                hintText: 'YourComment',
                errorText: errorTextshow,
                ),
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [

                const SizedBox(width: 8),
                Expanded(
                  child: DropdownButtonFormField(
                    initialValue: _rateController,
                    items: rateData
                        .map(
                          (g) => DropdownMenuItem(
                            value: g,
                            child: Row(
                              children: [

                                Text(g.toString()),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _rateController = value;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: onComment, child: const Text('Comment')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}