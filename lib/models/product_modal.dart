// "_id": "68b56d3bdd287e3f18a27b24",
// "ProductName": "Atiqa",
// "ProductCode": 90994,
// "Img": "sasdad",
// "Qty": 2009,
// "UnitPrice": 20098,
// "TotalPrice": 40376882

// Jei class nije type conversion (like: JSON to native or native to JSON) er kaj kore shei class guloke
// POJO(Plain Old Java Object) class or Modal class bole
class ProductModal {
  late String id;
  late String name;
  late int code;
  late String image;
  late int quantity;
  late int unitPrice;
  late int totalPrice;

  // Typecasting or data parsing
  ProductModal.fromJSON(Map<String, dynamic> productJSON) {
    name = productJSON["ProductName"];
    code = productJSON["ProductCode"];
    image = productJSON["Img"];
    quantity = productJSON["Qty"];
    unitPrice = productJSON["UnitPrice"];
    totalPrice = productJSON["TotalPrice"];
    id = productJSON["_id"];
  }
}
