import 'dart:convert';

import 'package:assingment2/constant/app_url.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('jwt_token', token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('jwt_token');
  }

  Future<void> clearStoredToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
  }
  var rememberMe = false.obs;
  void toggleRemember(bool? value) {
    rememberMe.value = value ?? false;
  }

  var otp = List.generate(6, (_) => '').obs;

  var isButtonEnabled = false.obs;

  void updateOtp(int index, String value) {
    otp[index] = value;
    _checkButtonState();
  }

  void _checkButtonState() {
    isButtonEnabled.value = !otp.contains('');
  }

  void verifyOtp() {
    String enteredOtp = otp.join();
    print('Entered OTP: $enteredOtp');
  }

  Future<bool> resendOtp({
    required String email,
  }) async {
    final url = Uri.parse(AppUrl.resendOtpUrl);
    print(url);

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email}),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          print("Resend OTP Success");
          return true;
        } else {
          print("Resend OTP Failed: ${data["message"]}");
          return false;
        }
      } else {
        print("Server Error");
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  void clearOtp() {
    for (int i = 0; i < otp.length; i++) {
      otp[i] = '';
    }
    _checkButtonState();
  }

  Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(AppUrl.loginUrl);
    print(url);

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          print("Login Success");
          if (data["data"] != null && data["data"]["token"] != null) {
            await saveToken(data["data"]["token"]);
          }
          return true;
        } else {
          print("Login Failed: ${data["message"]}");
          return false;
        }
      } else {
        print("Server Error");
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  Future<bool> registerUser({
    required String email,
    required String password,
    required String fullName
  })   async {
    final url = Uri.parse(AppUrl.registerUrl);
    print(url);

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password,"fullName":fullName}),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200|| response.statusCode==201) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          print("registration Success");
          return true;
        } else {
          print("Login Failed: ${data["message"]}");
          return false;
        }
      } else {
        print("Server Error");
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }



  Future<bool> otpVerification({
    required String email,
    required dynamic otp,

  })
  async {
    final url = Uri.parse(AppUrl.otpUrl);
    print(url);

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "otp": int.parse(otp.toString())}),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200|| response.statusCode==201) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          print("registration Success");
          if (data["data"] != null && data["data"]["token"] != null) {
            await saveToken(data["data"]["token"]);
          }
          return true;
        } else {
          print("Login Failed: ${data["message"]}");
          return false;
        }
      } else {
        print("Server Error");
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  Future<bool> forgotPassword({
    required String email,
  }) async {
    final url = Uri.parse(AppUrl.forgotPasswordUrl);
    print(url);

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email}),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          print("Forgot Password Success");
          return true;
        } else {
          print("Forgot Password Failed: ${data["message"]}");
          return false;
        }
      } else {
        print("Server Error");
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  Future<bool> resetPassword({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(AppUrl.resetPasswordUrl);
    print(url);

    try {
      String? token = await getToken();
      
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token",
        },
        body: jsonEncode({"email": email, "password": password}),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          print("Reset Password Success");
          return true;
        } else {
          print("Reset Password Failed: ${data["message"]}");
          return false;
        }
      } else {
        print("Server Error");
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
    required String token,
  }) async {
    final url = Uri.parse(AppUrl.changePasswordUrl);
    print(url);

    try {
      final response = await http.put(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "oldPassword": oldPassword,
          "newPassword": newPassword,
        }),
      );

      print("Status Code: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        if (data["success"] == true) {
          print("Change Password Success");
          return true;
        } else {
          print("Change Password Failed: ${data["message"]}");
          return false;
        }
      } else {
        print("Server Error");
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }

  Future<bool> completeProfile({
    required Map<String, String> data,
    required String imagePath,
  }) async {
    final url = Uri.parse(AppUrl.completeProfileUrl);
    print(url);

    try {
      String? token = await getToken();
      if (token == null) {
        print("No token found");
        return false;
      }

      var request = http.MultipartRequest('POST', url)
        ..headers.addAll({
          "Authorization": "Bearer $token",
        });

      // Add text fields
      data.forEach((key, value) {
        request.fields[key] = value;
      });

      // Add image file
      if (imagePath.isNotEmpty) {
        var pic = await http.MultipartFile.fromPath('profileImage', imagePath);
        request.files.add(pic);
      }

      var response = await request.send();
      var responseData = await http.Response.fromStream(response);

      print("Status Code: ${responseData.statusCode}");
      print("Response: ${responseData.body}");

      if (responseData.statusCode == 200 || responseData.statusCode == 201) {
        final resJson = jsonDecode(responseData.body);

        if (resJson["success"] == true) {
          print("Profile Completed Success");
          return true;
        } else {
          print("Profile Complete Failed: ${resJson["message"]}");
          return false;
        }
      } else {
        print("Server Error");
        return false;
      }
    } catch (e) {
      print("Error: $e");
      return false;
    }
  }
}
