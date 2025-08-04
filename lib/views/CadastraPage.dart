import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:finalproject/services/tokenStorageService.dart';

class CadastraPage extends StatefulWidget {
  const CadastraPage({super.key});

  @override
  State<CadastraPage> createState() => _CadastraPageState();
}

class _CadastraPageState extends State<CadastraPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _weightController = TextEditingController();
  final _colorController = TextEditingController();
  final _ageController = TextEditingController();

  bool _isLoading = false;

  Future<void> _salvarPet() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() => _isLoading = true);

  final url = Uri.parse('https://petadopt.onrender.com/pet/create');

  final token = await TokenStorageService().getToken();

  if (token == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Token não encontrado. Faça login novamente.')),
    );
    setState(() => _isLoading = false);
    return;
  }

  final response = await http.post(
    url,
    headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    },
    body: jsonEncode({
      "name": _nameController.text,
      "weight": _weightController.text,
      "color": _colorController.text,
      "age": _ageController.text,
    }),
  );

  setState(() => _isLoading = false);

  if (response.statusCode == 201 || response.statusCode == 200) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pet cadastrado com sucesso!')),
    );
    _formKey.currentState!.reset();
    _nameController.clear();
    _weightController.clear();
    _colorController.clear();
    _ageController.clear();
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Erro ao cadastrar pet.')),
    );
  }
}

  InputDecoration _inputStyle(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastrar Pet'),
        backgroundColor: Colors.indigoAccent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE0C3FC), Color(0xFF8EC5FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text(
                        '🐾 Novo Pet',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),

                      TextFormField(
                        controller: _nameController,
                        decoration: _inputStyle('Nome'),
                        validator: (value) => value!.isEmpty ? 'Digite o nome' : null,
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _weightController,
                        decoration: _inputStyle('Peso (kg)'),
                        keyboardType: TextInputType.number,
                        validator: (value) => value!.isEmpty ? 'Digite o peso' : null,
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _colorController,
                        decoration: _inputStyle('Cor'),
                        validator: (value) => value!.isEmpty ? 'Digite a cor' : null,
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _ageController,
                        decoration: _inputStyle('Idade (em meses ou anos)'),
                        keyboardType: TextInputType.number,
                        validator: (value) => value!.isEmpty ? 'Digite a idade' : null,
                      ),
                      const SizedBox(height: 20),

                      _isLoading
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _salvarPet,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.indigoAccent,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'Salvar',
                                  style: TextStyle(fontSize: 18),
                                ),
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
