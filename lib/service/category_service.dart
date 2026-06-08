import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mxpertz_task/models/category.dart';

class CategoryService {
  CategoryService._();

  static Stream<List<Category>> getCategories() {
    return FirebaseFirestore.instance
        .collection('category')
        .snapshots()
        .map(
          (data) =>
              data.docs.map((doc) => Category.fromMap(doc.data())).toList(),
        );
  }
}
