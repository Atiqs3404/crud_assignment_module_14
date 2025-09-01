import 'package:crud_app/widgets/showSnackBarMessage.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart';
import 'dart:convert';

import '../utils/urls.dart';

class ProductAddScreen extends StatefulWidget {
  const ProductAddScreen({super.key});

  @override
  State<ProductAddScreen> createState() => _ProductAddScreenState();
}

class _ProductAddScreenState extends State<ProductAddScreen> {

  // Add Product Progress
  bool _addProductInProgress = false;

  // Form Key
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Text Editing Controllers
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _codeTEController = TextEditingController();
  final TextEditingController _quantityTEController = TextEditingController();
  final TextEditingController _priceTEController = TextEditingController();
  final TextEditingController _urlTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Product")),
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
                const SizedBox(height: 15),
                Visibility(
                  visible: _addProductInProgress == false,
                  replacement: Center(
                    child: CircularProgressIndicator(),
                  ),
                  child: FilledButton(
                    onPressed: _onTapAddProductButton,
                    child: Text("Add product"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onTapAddProductButton() async {
    if(_formKey.currentState!.validate() == false){
      return;
    }

    _addProductInProgress = true;
    setState(() {});

    // Prepare url to request
    Uri uri = Uri.parse(Urls.createProductURL);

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
    Response response = await post(
      uri,
      headers: {"Content-Type": "application/json"},
      // Encode JSON
      body: jsonEncode(requestBody),
    );
    print(response.statusCode);
    print(response.body);

    if(response.statusCode == 200){
    // Decode JSON
    final decodedJSON = jsonDecode(response.body);
      if(decodedJSON["status"] == "success"){
        _clearTextFields();
        showSnackBarMessage(context, "Product created successfully");
      } else {
        final errorMessage = decodedJSON["data"];
        showSnackBarMessage(context, errorMessage);
      }
    }

    _addProductInProgress = false;
    setState(() {});
  }

  void _clearTextFields(){
    _nameTEController.clear();
    _codeTEController.clear();
    _quantityTEController.clear();
    _priceTEController.clear();
    _urlTEController.clear();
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
