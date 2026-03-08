import 'package:flutter/material.dart';

class ProductForm extends StatelessWidget {
  const ProductForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [

          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey),
            ),
            child: const Center(
              child: Text("Upload photo"),
            ),
          ),

          const SizedBox(height: 20),

          buildField("Product Name"),
          buildField("Select Category"),
          buildField("Description"),
          buildField("Price"),
          buildField("Brand"),
          buildField("Discount"),
          buildField("Stock"),
          buildField("Tags"),
          buildField("Active"),
          buildField("Weight"),
          buildField("Colors"),
          buildField("Dimensions"),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text("Submit"),
            ),
          )
        ],
      ),
    );
  }

  Widget buildField(String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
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