class Register {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String confirmpassword;

  Register({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirmpassword,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'phone': phone,
    'password': password,
    'confirmpassword' : confirmpassword,
  };
}
