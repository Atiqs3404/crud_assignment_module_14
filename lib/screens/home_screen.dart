import 'dart:convert';
import 'package:crud_app/screens/product_add_screen.dart';
import 'package:crud_app/utils/urls.dart';
import 'package:crud_app/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../models/product_modal.dart';

class HomeScreenCrudApp extends StatefulWidget {
  const HomeScreenCrudApp({super.key});

  @override
  State<HomeScreenCrudApp> createState() => _HomeScreenCrudAppState();
}

class _HomeScreenCrudAppState extends State<HomeScreenCrudApp> {
  List<ProductModal> _productList = [];

  // Loader while getting product list
  bool _getProductInProgress = false;

  @override
  void initState() {
    super.initState();
    _getProductList();
  }

  Future<void> _getProductList() async {
    _productList.clear();
    _getProductInProgress = true;
    setState(() {});

    Uri uri = Uri.parse(Urls.getProductURL);
    Response response = await get(uri);

    // Debug print can only print string and can do nothing else
    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      final decodedJSON = jsonDecode(response.body);
      for (Map<String, dynamic> productJSON in decodedJSON['data']) {
        // Named constructor
        ProductModal product = ProductModal.fromJSON(productJSON);

        _productList.add(product);
      }
    }
    _getProductInProgress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List'),

        // Refreshes product list
        actions: [
          IconButton(
            onPressed: () {
              // Gets new updated product list.
              _getProductList();
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Visibility(
        visible: _getProductInProgress == false,
        replacement: Center(child: CircularProgressIndicator()),
        child: ListView.separated(
          itemCount: _productList.length,
          itemBuilder: (context, index) {
            return product_item(
              product: _productList[index],
              refreshProductList: () {
                _getProductList();
              },
            );
          },
          separatorBuilder: (context, index) => Divider(indent: 72),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductAddScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
