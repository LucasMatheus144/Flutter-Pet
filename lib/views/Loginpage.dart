import 'package:flutter/material.dart';
import '../models/login.dart';
import '../models/Register.dart';
import '../services/authService.dart';
import 'HomePage.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _isRegisterMode = false;

  void _doLoginOrRegister() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    if (_isRegisterMode) {
      final registerRequest = Register(
        name: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        password: _passwordController.text,
        confirmpassword: _confirmPasswordController.text,
      );

      final success = await AuthService().register(registerRequest);
      setState(() => _isLoading = false);

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registro realizado com sucesso!')),
        );

        setState(() {
          _isRegisterMode = false;
          _formKey.currentState!.reset();
          _nameController.clear();
          _phoneController.clear();
          _confirmPasswordController.clear();
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Falha ao registrar.')),
        );
      }
      return;
    }

    final request = LoginRequest(
      email: _emailController.text,
      password: _passwordController.text,
    );

    final success = await AuthService().login(request);
    setState(() => _isLoading = false);

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Falha no login')),
      );
    }
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF74ebd5), Color(0xFFACB6E5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _isRegisterMode ? 'Criar Conta' : 'Login',
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),

                      if (_isRegisterMode) ...[
                        TextFormField(
                          controller: _nameController,
                          decoration: _inputDecoration('Nome'),
                          validator: (value) => value!.isEmpty ? 'Digite o nome' : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _phoneController,
                          decoration: _inputDecoration('Telefone'),
                          keyboardType: TextInputType.phone,
                          validator: (value) => value!.isEmpty ? 'Digite o telefone' : null,
                        ),
                        const SizedBox(height: 12),
                      ],

                      TextFormField(
                        controller: _emailController,
                        decoration: _inputDecoration('E-mail'),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) => value!.isEmpty ? 'Digite o e-mail' : null,
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _passwordController,
                        decoration: _inputDecoration('Senha'),
                        obscureText: true,
                        validator: (value) => value!.isEmpty ? 'Digite a senha' : null,
                      ),
                      const SizedBox(height: 12),

                      if (_isRegisterMode)
                        TextFormField(
                          controller: _confirmPasswordController,
                          decoration: _inputDecoration('Confirmar Senha'),
                          obscureText: true,
                          validator: (value) {
                            if (value!.isEmpty) return 'Confirme a senha';
                            if (value != _passwordController.text) return 'As senhas não coincidem';
                            return null;
                          },
                        ),

                      const SizedBox(height: 20),

                      _isLoading
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _doLoginOrRegister,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Colors.indigoAccent,
                                ),
                                child: Text(
                                  _isRegisterMode ? 'Registrar' : 'Entrar',
                                  style: const TextStyle(fontSize: 18),
                                ),
                              ),
                            ),

                      TextButton(
                        onPressed: () => setState(() => _isRegisterMode = !_isRegisterMode),
                        child: Text(
                          _isRegisterMode
                              ? 'Já tem conta? Faça login'
                              : 'Não tem conta? Cadastre-se',
                          style: const TextStyle(color: Colors.indigo),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
