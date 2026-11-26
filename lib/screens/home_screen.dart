import 'package:flutter/material.dart';

import 'formulario_screen.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  double tamanoImagen = 150;
  bool pulsando = false;

  void _enviar() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context, MaterialPageRoute(builder: (context) => const FormularioScreen()),
      );
    }
  }

  void _pulsando(bool pulsando) {
    setState(() {
      tamanoImagen = pulsando ? 90 : 150;
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sharing opportunities', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal.shade600,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Image.asset(
                'assets/images/logo.png',
                height: tamanoImagen,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                ),
                onTap: () => _pulsando(true),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese un nombre de usuario';
                  } else {
                    return null;
                  }
                },
                onTapOutside: (event) {
                  FocusScope.of(context).unfocus();
                  _pulsando(false);
                },
              ),

              const SizedBox(height: 10),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese una contraseña';
                  } else {
                    return null;
                  }
                },
                onTap: () => _pulsando(true),
                onTapOutside: (event) {
                  FocusScope.of(context).unfocus();
                  _pulsando(false);
                },
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: _enviar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text('Entrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }

}