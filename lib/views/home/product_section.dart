import 'package:flutter/material.dart';
import 'package:mxpertz_task/models/product.dart';
import 'package:mxpertz_task/service/product_service.dart';
import 'package:mxpertz_task/views/home/product_card.dart';

class ProductSection extends StatelessWidget {
  const ProductSection({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: ProductService.getProducts(),
      builder: (context, snapshots) {
        if (snapshots.connectionState == .waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshots.data == null || snapshots.hasError) {
          return const Center(child: Text('Something went wrong'));
        }

        List<Product> products = snapshots.data!;
        return GridView.builder(
          padding: const EdgeInsets.all(20),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: .65,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        );
      },
    );
  }
}
