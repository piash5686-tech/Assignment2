class ProductModel {
  String? id;
  String? name;
  String? description;
  double? price;
  int? stock;
  String? category;
  String? image;
  String? brand;
  bool? isDiscounted;
  double? discountPercent;
  List<String>? tags;
  bool? isActive;
  double? weight;
  List<String>? colors;
  String? dimensions;
  String? createdAt;

  ProductModel({
    this.id,
    this.name,
    this.description,
    this.price,
    this.stock,
    this.category,
    this.image,
    this.brand,
    this.isDiscounted,
    this.discountPercent,
    this.tags,
    this.isActive,
    this.weight,
    this.colors,
    this.dimensions,
    this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price']?.toDouble(),
      stock: json['stock'],
      category: json['category'],
      image: json['image'],
      brand: json['brand'],
      isDiscounted: json['isDiscounted'],
      discountPercent: json['discountPercent']?.toDouble(),
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      isActive: json['isActive'],
      weight: json['weight']?.toDouble(),
      colors: json['colors'] != null ? List<String>.from(json['colors']) : null,
      dimensions: json['dimensions'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'category': category,
      'image': image,
      'brand': brand,
      'isDiscounted': isDiscounted,
      'discountPercent': discountPercent,
      'tags': tags,
      'isActive': isActive,
      'weight': weight,
      'colors': colors,
      'dimensions': dimensions,
      'createdAt': createdAt,
    };
  }
}
