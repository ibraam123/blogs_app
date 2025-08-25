import 'package:flutter/material.dart';

void showSnackBar(context, message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar() // Hide any existing snackbar
    ..showSnackBar(SnackBar(content: Text(message)));
}
