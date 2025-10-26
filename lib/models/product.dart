class Product {
  final String id;
  final String productName;
  final num productCode;
  final String img;
  final num qty;
  final num unitPrice;
  final num totalPrice;

  Product({
    required this.id,
    required this.productName,
    required this.productCode,
    required this.img,
    required this.qty,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      productName: json['ProductName'],
      productCode: json['ProductCode'],
      img: json['Img'],
      qty: json['Qty'],
      unitPrice: json['UnitPrice'],
      totalPrice: json['TotalPrice'],
    );
  }
}
