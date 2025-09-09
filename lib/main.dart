import 'package:flutter/material.dart';
import 'package:shopify_clone/src/pages/my_store.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const MyStore());
  }
}
