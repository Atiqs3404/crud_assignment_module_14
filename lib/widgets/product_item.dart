import 'package:crud_app/screens/update_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../models/product_modal.dart';
import '../utils/urls.dart';

class product_item extends StatefulWidget {
  const product_item({
    super.key,
    required this.product,
    required this.refreshProductList,
  });

  final ProductModal product;
  final VoidCallback refreshProductList;

  @override
  State<product_item> createState() => _product_itemState();
}

class _product_itemState extends State<product_item> {
  bool _deleteInProgress = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        widget.product.image,
        width: 40,
        errorBuilder: (_, __, ___) {
          return Icon(Icons.error_outline, size: 40);
        },
      ),
      title: Text(
        widget.product.name,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Code: ${widget.product.code}"),
          Text("Quantity: ${widget.product.quantity}"),
          Text("Unit price: ${widget.product.unitPrice}"),
        ],
      ),
      trailing: Visibility(
        visible: _deleteInProgress == false,
        replacement: CircularProgressIndicator(),
        child: PopupMenuButton<ProductOptions>(
          itemBuilder: (context) {
            return [
              PopupMenuItem(
                value: ProductOptions.update,
                child: Text("Update"),
              ),
              PopupMenuItem(
                value: ProductOptions.delete,
                child: Text("Delete"),
              ),
            ];
          },
          onSelected: (ProductOptions selectedOption) {
            if (selectedOption == ProductOptions.delete) {
              _deleteProduct();
            } else if (selectedOption == ProductOptions.update) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => UpdateScreen(product: widget.product,)),
              );
            }
          },
        ),
      ),
    );
  }

  Future<void> _deleteProduct() async {
    // Loader
    _deleteInProgress = true;
    setState(() {});

    // Note without the widget, product.id gives error(Instance member 'id' can't be accessed using static access.)
    Uri uri = Uri.parse(Urls.deleteProductURL(widget.product.id));
    Response response = await get(uri);

    // Debug print can only print string and can do nothing else
    debugPrint(response.statusCode.toString());
    debugPrint(response.body);

    if (response.statusCode == 200) {
      widget.refreshProductList();
    }
    // Loader reset
    _deleteInProgress = false;
    setState(() {});
  }


}

enum ProductOptions { update, delete }
