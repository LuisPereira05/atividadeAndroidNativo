import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const platform = MethodChannel('com.example/native');

  Future<void> _showToast() async {
    try {
      await platform.invokeMethod('showToast', {"message": "uma mensagem curta"});
    } on PlatformException catch (e) {
      debugPrint("Erro ao chamar toast: ${e.message}");
    }
  }

  Future<void> _showAlertDialog() async {
    try {
      await platform.invokeMethod('showAlertDialog', {
        "title": "Título",
        "message": "Mensagem :D"
      });
    } on PlatformException catch (e) {
      debugPrint("Erro ao chamar alert: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MethodChannel Demo',
      home: Scaffold(
        appBar: AppBar(title: const Text("Atividade 2 - Mobile II")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _showToast,
                child: const Text("Mostrar Toast"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _showAlertDialog,
                child: const Text("Mostrar AlertDialog"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
