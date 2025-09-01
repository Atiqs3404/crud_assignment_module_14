import 'dart:convert';

import 'package:crud_app/models/product_modal.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../utils/urls.dart';
import '../widgets/showSnackBarMessage.dart';

class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key, required this.product});

  final ProductModal product;

  @override
  State<UpdateScreen> createState() => _ProductAddScreenState();
}

class _ProductAddScreenState extends State<UpdateScreen> {
  // Add Product Progress
  bool _updateProductInProgress = false;

  // Form Key
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Text Editing Controllers
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _codeTEController = TextEditingController();
  final TextEditingController _quantityTEController = TextEditingController();
  final TextEditingController _priceTEController = TextEditingController();
  final TextEditingController _urlTEController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameTEController.text = widget.product.name;
    _codeTEController.text = widget.product.code.toString();
    _quantityTEController.text = widget.product.quantity.toString();
    _priceTEController.text = widget.product.unitPrice.toString();
    _urlTEController.text = widget.product.image;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Product")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Product Name
                TextFormField(
                  textInputAction: TextInputAction.next,
                  controller: _nameTEController,
                  decoration: InputDecoration(
                    labelText: "Product name",
                    hintText: "Product name",
                  ),
                  validator: (String? value){
                    if(value?.trim().isEmpty ?? true){
                      return "Enter your value";
                    }
                    return null;
                  },
                ),
                // Product Code
                TextFormField(
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  controller: _codeTEController,
                  decoration: InputDecoration(
                    labelText: "Product Code",
                    hintText: "Product Code",
                  ),
                  validator: (String? value){
                    if(value?.trim().isEmpty ?? true){
                      return "Enter your value";
                    }
                    return null;
                  },
                ),
                // Product Quantity
                TextFormField(
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  controller: _quantityTEController,
                  decoration: InputDecoration(
                    labelText: "Quantity",
                    hintText: "Quantity",
                  ),
                  validator: (String? value){
                    if(value?.trim().isEmpty ?? true){
                      return "Enter your value";
                    }
                    return null;
                  },
                ),
                // Product Unit Price
                TextFormField(
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  controller: _priceTEController,
                  decoration: InputDecoration(
                    labelText: "Unit price",
                    hintText: "Unit price",
                  ),
                  validator: (String? value){
                    if(value?.trim().isEmpty ?? true){
                      return "Enter your value";
                    }
                    return null;
                  },
                ),
                // Product Image URL
                TextFormField(
                  controller: _urlTEController,
                  decoration: InputDecoration(
                    labelText: "Image URL",
                    hintText: "Image URL",
                  ),
                  validator: (String? value){
                    if(value?.trim().isEmpty ?? true){
                      return "Enter your value";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                Visibility(
                  visible: _updateProductInProgress == false,
                  replacement: Center(
                    child: CircularProgressIndicator(),
                  ),
                  child: FilledButton(onPressed: () {
                    _updateProduct();
                  }, child: Text("update product")),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _clearTextFields(){
    _nameTEController.clear();
    _codeTEController.clear();
    _quantityTEController.clear();
    _priceTEController.clear();
    _urlTEController.clear();
  }

  Future<void> _updateProduct() async {
    Uri uri = Uri.parse(Urls.updateProductURL(widget.product.id));
    Response response = await get(uri);


    // Prepare data
    int totalPrice =
        int.parse(_priceTEController.text) *
            int.parse(_quantityTEController.text);

    Map<String, dynamic> requestBody = {
      "ProductName": _nameTEController.text.trim(),
      "ProductCode": int.parse(_codeTEController.text.trim()),
      "Img": _urlTEController.text.trim(),
      "Qty": int.parse(_quantityTEController.text.trim()),
      "UnitPrice": int.parse(_priceTEController.text.trim()),
      "TotalPrice": totalPrice,
    };

    // Request with data
    Response res = await post(
      uri,
      headers: {"Content-Type": "application/json"},
      // Encode JSON
      body: jsonEncode(requestBody),
    );
    print(res.statusCode);
    print(res.body);

    if(res.statusCode == 200) {
      final decodedJSON = jsonDecode(res.body);
      if(decodedJSON["status"] == "success"){
        _clearTextFields();
        showSnackBarMessage(context, "Product updated successfully");
      } else {
        final errorMessage = decodedJSON["data"];
        showSnackBarMessage(context, errorMessage);
      }
    }
  }

  @override
  void dispose() {
    _nameTEController.dispose();
    _codeTEController.dispose();
    _quantityTEController.dispose();
    _priceTEController.dispose();
    _urlTEController.dispose();
    super.dispose();
  }
}
