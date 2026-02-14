import 'package:flutter/material.dart';

import '../modal/response_model.dart';


class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState
    extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.thumbnail),
            const SizedBox(height: 16),

            Text(
              product.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              product.description,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 10),

            Text("Price: \$${product.price}",
                style: const TextStyle(fontSize: 18)),

            Text("Rating: ${product.rating}"),
            Text("Stock: ${product.stock}"),
            Text("Brand: ${product.brand}"),
            Text("Category: ${product.category}"),
            Text("SKU: ${product.sku}"),
            Text("Warranty: ${product.warrantyInformation}"),
            Text("Shipping: ${product.shippingInformation}"),
            Text("Return Policy: ${product.returnPolicy}"),
            Text("Minimum Order: ${product.minimumOrderQuantity}"),
          ],
        ),
      ),
    );
  }
}