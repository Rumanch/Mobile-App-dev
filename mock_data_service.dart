import 'package:mad_project/models/food.dart';
import 'package:mad_project/models/restaurant.dart';

class MockDataService {
  static List<Restaurant> getRestaurants() {
    return [
      Restaurant(
        id: '1',
        name: 'Burger King',
        imageUrl:
            'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGJ1cmdlciUyMGtpbmd8ZW58MHx8MHx8fDA%3D',
        rating: 4.5,
        deliveryTime: '25-35 min',
        deliveryFee: '\$2.99',
        menu: [
          // ... menu items
        ],
        category: 'Burgers',
      ),
      Restaurant(
        id: '2',
        name: 'Pizza Hut',
        imageUrl:
            'https://images.unsplash.com/photo-1574126154517-d1e0d89e7344?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8cGl6emF8ZW58MHx8MHx8fDA%3D',
        rating: 4.2,
        deliveryTime: '30-45 min',
        deliveryFee: '\$3.99',
        menu: [
          // ... menu items
        ],
        category: 'Pizza',
      ),
      Restaurant(
        id: '3',
        name: 'Sushi Palace',
        imageUrl:
            'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8c3VzaGl8ZW58MHx8MHx8fDA%3D',
        rating: 4.8,
        deliveryTime: '40-50 min',
        deliveryFee: '\$5.99',
        menu: [],
        category: 'Sushi',
      ),
    ];
  }
}
