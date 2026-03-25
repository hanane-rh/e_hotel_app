class Hotel {
  final int id;
  final String name;
  final String city;
  final int price;
  final double rating;
  final String image;
  final String description;

  Hotel({
    required this.id,
    required this.name,
    required this.city,
    required this.price,
    required this.rating,
    required this.image,
    required this.description,
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      id: json['id'],
      name: json['name'],
      city: json['city'],
      price: json['price'],
      rating: json['rating'].toDouble(),
      image: json['image'],
      description: json['description'],
    );
  }
}
