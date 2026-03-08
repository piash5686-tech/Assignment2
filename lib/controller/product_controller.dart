import 'dart:convert';
import 'package:assingment2/constant/app_url.dart';
import 'package:assingment2/controller/auth_controller.dart';
import 'package:assingment2/models/all_product_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ProductController extends GetxController {
  final AuthController _authController = Get.put(AuthController());
  var isLoading = false.obs;
  var products = <Data>[].obs;

  Future<void> getAllProducts() async {
    isLoading.value = true;
    final url = Uri.parse(AppUrl.productsUrl);
    print(">>> Fetching products from: $url");

    try {
      String? token = await _authController.getToken();
      print(">>> Token: ${token != null ? 'Found' : 'NOT FOUND - will try without auth'}");

      final response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
      );

      print(">>> Status: ${response.statusCode}");
      print(">>> Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          final allProductData = AllProductDataModel.fromJson(data);
          if (allProductData.data != null) {
            products.value = allProductData.data!;
            print(">>> Products loaded: ${products.length}");
          }
        } else {
          print(">>> API success=false: ${data['message']}");
        }
      } else {
        print(">>> HTTP Error: ${response.body}");
      }
    } catch (e, st) {
      print(">>> Exception: $e");
      print(">>> StackTrace: $st");
    } finally {
      isLoading.value = false;
    }
  }

  Future<Data?> getSingleProduct(String productId) async {
    final url = Uri.parse('${AppUrl.productsUrl}/$productId');

    try {
      String? token = await _authController.getToken();
      final response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          return Data.fromJson(data["data"]);
        }
      }
    } catch (e) {
      print("Error fetching single product: $e");
    }
    return null;
  }

  Future<bool> createProduct({
    required Map<String, dynamic> data,
    required String? imagePath,
  }) async {
    isLoading.value = true;
    final url = Uri.parse(AppUrl.productsUrl);

    try {
      String? token = await _authController.getToken();
      if (token == null) return false;

      var request = http.MultipartRequest('POST', url)
        ..headers.addAll({"Authorization": "Bearer $token"});

      // Add text fields
      data.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      // Add tags and colors as array strings (adjust as needed by API)
      if (data['tags'] != null && data['tags'] is List) {
        for (var i = 0; i < data['tags'].length; i++) {
           request.fields['tags[$i]'] = data['tags'][i];
        }
      }
      
      if (data['colors'] != null && data['colors'] is List) {
        for (var i = 0; i < data['colors'].length; i++) {
           request.fields['colors[$i]'] = data['colors'][i];
        }
      }

      if (imagePath != null && imagePath.isNotEmpty) {
        var pic = await http.MultipartFile.fromPath('image', imagePath);
        request.files.add(pic);
      }

      var response = await request.send();
      var responseData = await http.Response.fromStream(response);

      if (responseData.statusCode == 200 || responseData.statusCode == 201) {
        await getAllProducts(); // Refresh list
        return true;
      }
    } catch (e) {
      print("Error creating product: $e");
    } finally {
      isLoading.value = false;
    }
    return false;
  }

  Future<bool> updateProduct({
    required String productId,
    required Map<String, dynamic> data,
    required String? imagePath,
  }) async {
    isLoading.value = true;
    final url = Uri.parse('${AppUrl.productsUrl}/$productId');

    try {
      String? token = await _authController.getToken();
      if (token == null) return false;

      var request = http.MultipartRequest('PUT', url)
        ..headers.addAll({"Authorization": "Bearer $token"});

      data.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      if (imagePath != null && imagePath.isNotEmpty) {
        var pic = await http.MultipartFile.fromPath('image', imagePath);
        request.files.add(pic);
      }

      var response = await request.send();
      var responseData = await http.Response.fromStream(response);

      if (responseData.statusCode == 200) {
        await getAllProducts(); // Refresh list
        return true;
      }
    } catch (e) {
      print("Error updating product: $e");
    } finally {
      isLoading.value = false;
    }
    return false;
  }

  Future<bool> deleteProduct(String productId) async {
    final url = Uri.parse('${AppUrl.productsUrl}/$productId');

    try {
      String? token = await _authController.getToken();
      final response = await http.delete(
        url,
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        products.removeWhere((p) => p.id == productId);
        return true;
      }
    } catch (e) {
      print("Error deleting product: $e");
    }
    return false;
  }
}
