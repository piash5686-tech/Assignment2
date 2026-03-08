import 'dart:io';
import 'package:assingment2/controller/product_controller.dart';
import 'package:assingment2/models/all_product_model.dart';
import 'package:assingment2/widgets/custom_button.dart';
import 'package:assingment2/widgets/custom_title_subtitle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProduct extends StatefulWidget {
  final Data product;
  const EditProduct({super.key, required this.product});

  @override
  State<EditProduct> createState() => _EditProductState();
}

class _EditProductState extends State<EditProduct> {
  final ProductController productController = Get.find<ProductController>();

  late TextEditingController nameC;
  late TextEditingController categoryC;
  late TextEditingController descC;
  late TextEditingController priceC;
  late TextEditingController brandC;
  late TextEditingController discountC;
  late TextEditingController stockC;
  late TextEditingController tagsC;
  late TextEditingController activeC;
  late TextEditingController weightC;
  late TextEditingController colorsC;
  late TextEditingController dimenC;

  File? image;
  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    nameC = TextEditingController(text: widget.product.name ?? '');
    categoryC = TextEditingController(text: widget.product.category ?? '');
    descC = TextEditingController(text: widget.product.description ?? '');
    priceC = TextEditingController(text: widget.product.price?.toString() ?? '0.0');
    brandC = TextEditingController(text: widget.product.brand ?? '');
    discountC = TextEditingController(text: widget.product.discountPercent?.toString() ?? '0.0');
    stockC = TextEditingController(text: widget.product.stock?.toString() ?? '0');
    tagsC = TextEditingController(text: widget.product.tags?.join(', ') ?? '');
    activeC = TextEditingController(text: widget.product.isActive?.toString() ?? 'true');
    weightC = TextEditingController(text: widget.product.weight?.toString() ?? '0.0');
    colorsC = TextEditingController(text: widget.product.colors?.join(', ') ?? '');
    dimenC = TextEditingController(text: widget.product.dimensions ?? '');
  }

  Future pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });
    }
  }

  void submitProduct() async {
    if (nameC.text.isEmpty || priceC.text.isEmpty) {
      Get.snackbar("Error", "Name and Price are required.");
      return;
    }

    Map<String, dynamic> data = {
      "name": nameC.text,
      "category": categoryC.text,
      "description": descC.text,
      "price": double.tryParse(priceC.text) ?? 0.0,
      "brand": brandC.text,
      "discountPercent": double.tryParse(discountC.text) ?? 0.0,
      "isDiscounted": (double.tryParse(discountC.text) ?? 0.0) > 0,
      "stock": int.tryParse(stockC.text) ?? 0,
      "isActive": activeC.text.toLowerCase() == 'true',
      "weight": double.tryParse(weightC.text) ?? 0.0,
      "dimensions": dimenC.text,
      "tags": tagsC.text.split(',').map((e) => e.trim()).toList(),
      "colors": colorsC.text.split(',').map((e) => e.trim()).toList(),
    };

    bool success = await productController.updateProduct(productId: widget.product.id ?? '', data: data, imagePath: image?.path);
    if (success) {
      Get.snackbar("Success", "Product updated successfully");
      Get.back();
    } else {
      Get.snackbar("Error", "Failed to update product");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(child: const Text("Edit Product")),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey),
                  image: image != null
                      ? DecorationImage(
                          image: FileImage(image!),
                          fit: BoxFit.cover,
                        )
                      : widget.product.image != null
                          ? DecorationImage(
                              image: NetworkImage(widget.product.image!),
                              fit: BoxFit.cover,
                            )
                          : null,
                ),
                child: (image == null && widget.product.image == null)
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_photo_alternate),
                          CustomTitleAndSubtitle(
                            title: 'Upload photo',
                            subtitle: 'Upload the front side of your document\nSupports: JPG, PNG, PDF',
                            textAlign: TextAlign.center,
                          )
                        ],
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            Text("Product Name", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Type product Name", nameC),
            Text("Select Category", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Select Category", categoryC),
            Text("Description", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Type Description", descC),
            Text("Price", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Type Price", priceC, TextInputType.number),
            Text("Brand", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Select Brand", brandC),
            Text("Discount", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Type Discount", discountC, TextInputType.number),
            Text("Stock", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Select Stock", stockC, TextInputType.number),
            Text("Tags", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Comma separated tags", tagsC),
            Text("Active", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("true or false", activeC),
            Text("Weight", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Select Weight", weightC, TextInputType.number),
            Text("Colors", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Comma separated colors", colorsC),
            Text("Dimensions", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            buildField("Dimensions", dimenC),
            const SizedBox(height: 20),
            Obx(() => SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: productController.isLoading.value ? 'Loading...' : 'Submit',
                  onTap: productController.isLoading.value ? () {} : submitProduct,
                ))),
          ],
        ),
      ),
    );
  }

  Widget buildField(String hint, TextEditingController controller, [TextInputType type = TextInputType.text]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}