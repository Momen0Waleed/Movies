class SignUpRequest {
  final String name;
  final String password;
  final String confirmPassword;
  final String email;
  final String phone;
  final int avaterId;

  SignUpRequest({required this.confirmPassword, required this.phone, required this.avaterId,
      required this.name, required this.password, required this.email});

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "password": password,
      "email": email,
      "confirmPassword": confirmPassword,
      "phone": phone,
      "avaterId": avaterId,
    };
  }
}
