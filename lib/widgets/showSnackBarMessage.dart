import 'package:flutter/material.dart';

void showSnackBarMessage(BuildContext context, title){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(title)));
}