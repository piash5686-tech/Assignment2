import 'package:assingment2/controller/product_controller.dart';
import 'package:assingment2/utils/colors.dart';
import 'package:assingment2/views/Home/add_new_product_screen.dart';
import 'package:assingment2/widgets/custom_button.dart';
import 'package:assingment2/widgets/custom_single_product_grid.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ProductController productController;

  @override
  void initState() {
    super.initState();
    // Use existing controller if registered, otherwise create new one
    productController = Get.isRegistered<ProductController>()
        ? Get.find<ProductController>()
        : Get.put(ProductController());
    // Always refresh products when screen opens
    productController.getAllProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,


      body: SafeArea(

        child: Column(

          children: [
            const SizedBox(height: 20),

            ListTile(
              leading: const CircleAvatar(
                backgroundImage: AssetImage("assets/images/Ellipse 1200.png"),
              ),
              title: const Text(
                "Hi, Wade Warren!",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: const Text(
                "Golder Avenue, Abuja",
                style: TextStyle(color: Colors.white70),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "My Services",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            "Ongoing",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text("Upcoming"),
                      ],
                    ),

                    const SizedBox(height: 20),


                    Expanded(
                      child: Obx(() {
                        if (productController.isLoading.value) {
                          return Center(child: CircularProgressIndicator());
                        }

                        if (productController.products.isEmpty) {
                          return Center(child: Text('No products available.'));
                        }

                        return GridView.builder(
                          itemCount: productController.products.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: .8,
                          ),
                          itemBuilder: (_, index) {
                            return CustomSingleProductGrid(
                              product: productController.products[index],
                            );
                          },
                        );
                      }),
                    ),

                    const SizedBox(height: 15),


                    SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                        text: 'Create Product',
                        onTap: () {
                          Get.to(() => const AddProduct());
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}