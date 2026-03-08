// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class ProductDetailsScreen extends StatelessWidget {
//   const ProductDetailsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Service Detail"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             Container(
//               height: 200,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(16),
//                 image: const DecorationImage(
//                   image: AssetImage("assets/headphone.png"),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: const [
//
//                 Text(
//                   "Headphone",
//                   style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold),
//                 ),
//
//                 Text("\$22.50")
//               ],
//             ),
//
//             const SizedBox(height: 10),
//
//             const Text(
//               "Corsair Gaming Headphones",
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//
//             const SizedBox(height: 15),
//
//             Wrap(
//               spacing: 10,
//               runSpacing: 10,
//               children: [
//
//                 chip("Peripherals Category"),
//                 chip("Gaming"),
//                 chip("Corsair Brand"),
//                 chip("Weight: 0.9"),
//                 chip("Dimensions: 45 x 13 x 2.5 cm"),
//
//               ],
//             ),
//
//             const SizedBox(height: 20),
//
//             const Text(
//                 "PipeMaster Plumbing is not just a service, it's a commitment to providing reliable and efficient plumbing solutions."),
//
//             const Spacer(),
//
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () {},
//                 child: const Text("Edit Product"),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget chip(String text) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//           horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.blue.shade100,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(text),
//     );
//   }
// }

import 'package:assingment2/controller/product_controller.dart';
import 'package:assingment2/models/all_product_model.dart';
import 'package:assingment2/utils/colors.dart';
import 'package:assingment2/views/Home/edit_product_screen.dart';
import 'package:assingment2/widgets/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  final Data product;
  const ProductDetails({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Row(
            children: [
              Text(
                'Service Detail',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
              ),
              SizedBox(width: 100),
              IconButton(
                onPressed: () async {
                  bool confirm = await Get.defaultDialog(
                    title: "Delete Product",
                    middleText: "Are you sure you want to delete this product?",
                    textConfirm: "Yes",
                    textCancel: "No",
                    confirmTextColor: Colors.white,
                    onConfirm: () => Get.back(result: true),
                    onCancel: () => Get.back(result: false),
                  ) ?? false;

                  if (confirm && product.id != null) {
                    final ProductController controller = Get.find<ProductController>();
                    bool success = await controller.deleteProduct(product.id!);
                    if (success) {
                      Get.back();
                      Get.snackbar("Success", "Product deleted successfully");
                    } else {
                      Get.snackbar("Error", "Failed to delete product");
                    }
                  }
                },
                icon: Icon(Icons.delete_forever_sharp, color: Colors.red),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: product.image != null && product.image!.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(product.image!),
                            fit: BoxFit.cover,
                          )
                        : DecorationImage(
                            image: AssetImage("assets/images/heard.png"),
                            fit: BoxFit.cover,
                          ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product.name ?? "Unknown",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "\$${product.price?.toStringAsFixed(2) ?? '0.00'}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      (product.stock ?? 0) > 0 ? "In Stock (${product.stock})" : "Out of Stock",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: (product.stock ?? 0) > 0 ? Colors.green : Colors.red,
                      ),
                    ),
                    if (product.isDiscounted == true && product.discountPercent != null)
                      Text(
                        "Discount: ${product.discountPercent}%",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black45,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),

                Text(
                  product.description ?? 'No Description',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    if (product.category != null) chip("Category: ${product.category}"),
                    if (product.brand != null) chip("Brand: ${product.brand}"),
                    if (product.weight != null) chip("Weight: ${product.weight}"),
                    if (product.dimensions != null) chip("Dimensions: ${product.dimensions}"),
                    if (product.colors != null && product.colors!.isNotEmpty) chip("Colors: ${product.colors!.join(', ')}"),
                    if (product.tags != null && product.tags!.isNotEmpty) chip("Tags: ${product.tags!.join(', ')}"),
                  ],

                ),

                const SizedBox(height: 20),

                Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),

                Text(
                  product.description ?? "No description available.",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.black54,
                  ),
                ),
                Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    text: 'Edit Product',
                    onTap: () {
                      Get.to(() => EditProduct(product: product));
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    height: 30,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      product.category ?? 'Uncategorized',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Colors.deepPurpleAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.fielpdBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text),
    );
  }
}
