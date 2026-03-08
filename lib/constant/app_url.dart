class AppUrl {
  static const baseUrl = "https://product-management-seven-xi.vercel.app/api/v1";
  static const registerUrl = "${baseUrl}/users/register";
  static const loginUrl = "${baseUrl}/auth/login";
  static const otpUrl = "${baseUrl}/auth/verify-otp";
  static const forgotPasswordUrl = "${baseUrl}/auth/forgot-password";
  static const resendOtpUrl = "${baseUrl}/auth/resend-otp";
  static const changePasswordUrl = "${baseUrl}/auth/change-password";
  static const resetPasswordUrl = "${baseUrl}/auth/reset-password";
  static const completeProfileUrl = "${baseUrl}/users/complete-profile";
  static const productsUrl = "${baseUrl}/products";
}