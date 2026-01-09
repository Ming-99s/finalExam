import 'restaurant_type.dart';
import './restaurantComment.dart';

class Restaurant {

  final String name;
  final String address;
  final RestaurantType type;
  List<Comment>? comment;
 
  Restaurant({required this.name, required this.address, required this.type,List<Comment>? comment}) : comment = comment ?? [];

  double findAvg(Restaurant restaurant){
    final comment = restaurant.comment;

    if(comment == null || comment.isEmpty){
      return 0;
    }
    double avg;
    double total = 0;

    for(int i=0;i<restaurant.comment!.length ; i++){
      total += comment[i].star;
    }
    avg = total / comment.length;

    return avg;

  }
}
