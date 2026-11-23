class RegisterRequest {
  String name;
  String phone;
  String email;
  String password;

  RegisterRequest(
      {required this.name, required this.phone, required this.email, required this.password});

  Map<String, dynamic>toJson() =>{
  "name": name,
  "phone": phone,
  "email":email,
  "password": password,
  "rePassword":password,
  };

}