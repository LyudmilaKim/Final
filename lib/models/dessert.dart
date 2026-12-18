import 'package:equatable/equatable.dart';

class Dessert extends Equatable {
  const Dessert({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.weight,
    required this.description,
    required this.imageUrl,
  });

  final int id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final int weight;
  final String description;
  final String imageUrl;

  factory Dessert.fromJson(Map<String, dynamic> json) {
    return Dessert(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? 'Unknown dessert',
      category: json['category'] as String? ?? 'Other',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      weight: (json['weight'] as num?)?.toInt() ?? 0,
      description: json['description'] as String? ?? '',
      imageUrl: json['image'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'price': price,
        'rating': rating,
        'weight': weight,
        'description': description,
        'image': imageUrl,
      };

  @override
  List<Object?> get props =>
      [id, name, category, price, rating, weight, description, imageUrl];
}