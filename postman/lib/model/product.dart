class Product{
  int id;
  String title; 
  String description; 
  String image; 
  dynamic price; 
  String category;
  Product({
    required this.id, 
    required this.title, 
    required this.image, 
    required this.price, 
    required this.category, 
    required this.description
  });
  factory Product.fromJson(Map<String , dynamic>json){
    return Product(
      id: json['id'] ?? 0, 
      title: json['title'] ??'', 
      image: json['image'] ??'', 
      price: json['price'] ??'', 
      category: json['category'] ??'', 
      description: json['description'] ?? 0);
  }
}