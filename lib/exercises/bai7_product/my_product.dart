import 'package:flutter/material.dart';
import 'package:flutter_exercises_collection/exercises/bai7_product/api.dart';
import 'package:flutter_exercises_collection/exercises/bai7_product/product.dart';


class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  @override
  Widget build(BuildContext context) {
    var api = API();
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("Sản phẩm", style: TextStyle(color: Colors.white)),
      ),

      body: FutureBuilder(
        future: api.getAllProduct(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          List<Product> ls = snap.data!;

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio:  0.68, // bạn có thể điều chỉnh tùy ý
              ),
              itemCount: ls.length,
              itemBuilder: (context, index) {
                return buildProductCard(ls[index]);
              },
            ),
          );
        },
      ),
    );
  }

  // ================================
  //   HÀM HIỂN THỊ SAO ⭐
  // ================================
  Widget buildRatingStars(double rating) {
    List<Widget> stars = [];

    int fullStars = rating.floor(); // số sao đầy
    bool hasHalfStar = (rating - fullStars) >= 0.5; // có nửa sao không?

    for (int i = 0; i < fullStars; i++) {
      stars.add(const Icon(Icons.star, color: Colors.orange, size: 14));
    }

    if (hasHalfStar) {
      stars.add(const Icon(Icons.star_half, color: Colors.orange, size: 14));
    }

    while (stars.length < 5) {
      stars.add(const Icon(Icons.star_border, color: Colors.orange, size: 14));
    }

    return Row(children: stars);
  }

  // ================================
  //   UI MỖI SẢN PHẨM
  // ================================
  Widget buildProductCard(Product p) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ẢNH
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              child: Image.network(p.image, fit: BoxFit.cover),
            ),
          ),

          // Phần tên + giá + rating chiếm phần còn lại cố định chiều cao
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên sản phẩm
                  Text(
                    p.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Giá
                  Text(
                    "${p.price}₫",
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Rating
                  Row(
                    children: [
                      buildRatingStars(p.rating.rate),
                      const SizedBox(width: 4),
                      Text(
                        p.rating.rate.toString(),
                        style: const TextStyle(fontSize: 12),
                      ),
                      const Spacer(),
                      Text(
                        "Đã bán ${p.rating.count}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
