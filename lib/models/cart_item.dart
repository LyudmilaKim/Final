import 'package:equatable/equatable.dart';

import 'dessert.dart';

class CartItem extends Equatable {
  const CartItem({required this.dessert, required this.quantity});

  final Dessert dessert;
  final int quantity;

  double get total => dessert.price * quantity;

  CartItem copyWith({int? quantity}) =>
      CartItem(dessert: dessert, quantity: quantity ?? this.quantity);

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        dessert: Dessert.fromJson(json['dessert'] as Map<String, dynamic>),
        quantity: (json['quantity'] as num).toInt(),
      );

  Map<String, dynamic> toJson() => {
        'dessert': dessert.toJson(),
        'quantity': quantity,
      };

  @override
  List<Object?> get props => [dessert, quantity];
}