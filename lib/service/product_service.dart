import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mxpertz_task/models/product.dart';

class ProductService {
  ProductService._();

  static Stream<List<Product>> getProducts() {
    return FirebaseFirestore.instance
        .collection('product')
        .snapshots()
        .map(
          (data) =>
              data.docs.map((doc) => Product.fromMap(doc.data())).toList(),
        );
  }
}
