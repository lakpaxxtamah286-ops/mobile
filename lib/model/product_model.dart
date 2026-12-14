class ProductModel {
  String id;
  String name;
  String price;
  String quantity;
  String description;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'name': this.name,
      'price': this.price,
      'quantity': this.quantity,
      'description': this.description,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      name: map['name'] as String,
      price: map['price'] as String,
      quantity: map['quantity'] as String,
      description: map['description'] as String,
    );
  }
}