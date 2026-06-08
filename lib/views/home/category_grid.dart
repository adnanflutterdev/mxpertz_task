import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mxpertz_task/models/category.dart';
import 'package:mxpertz_task/service/category_service.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: CategoryService.getCategories(),
      builder: (context, snapshots) {
        if (snapshots.connectionState == .waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshots.data == null || snapshots.hasError) {
          return const Center(child: Text('Something went wrong'));
        }

        List<Category> categories = snapshots.data!;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: .8,
          ),
          itemBuilder: (context, index) {
            return Column(
              children: [
                Container(
                  width: 55,
                  height: 55,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.orange.shade100),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: categories[index].image,
                    imageBuilder: (context, imageProvider) {
                      return Container(
                        width: 55,
                        height: 55,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.orange.shade100),
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(image: imageProvider),
                        ),
                      );
                    },
                    fit: BoxFit.cover,
                    errorWidget: (_, _, error) {
                      return const Icon(Icons.error);
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Text(categories[index].name, textAlign: TextAlign.center),
              ],
            );
          },
        );
      },
    );
  }
}
