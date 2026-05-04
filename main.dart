import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaIMC(),
    );
  }
}

class TelaIMC extends StatefulWidget {
  @override
  _TelaIMCState createState() => _TelaIMCState();
}

class _TelaIMCState extends State<TelaIMC> {
  final nomeController = TextEditingController();
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  String resultado = "";

  void calcularIMC() {
    final nome = nomeController.text;
    final peso = double.tryParse(pesoController.text);
    final altura = double.tryParse(alturaController.text);

    if (nome.isEmpty || peso == null || altura == null) {
      setState(() {
        resultado = "Preencha todos os campos corretamente!";
      });
      return;
    }

    double alt = altura / 100;
    double imc = peso / (alt * alt);

    String classificacao;

    if (imc < 16) {
      classificacao = "Magreza grave";
    } else if (imc < 17) {
      classificacao = "Magreza moderada";
    } else if (imc < 18.5) {
      classificacao = "Magreza leve";
    } else if (imc < 25) {
      classificacao = "Saudável";
    } else if (imc < 30) {
      classificacao = "Sobrepeso";
    } else if (imc < 35) {
      classificacao = "Obesidade I";
    } else if (imc < 40) {
      classificacao = "Obesidade II";
    } else {
      classificacao = "Obesidade mórbida";
    }

    setState(() {
      resultado = """
$nome
$classificacao
Seu IMC: ${imc.toStringAsFixed(2)}
Seu Peso: $peso
Sua Altura: $altura
""";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculadora IMC"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nomeController,
              decoration: InputDecoration(labelText: "Nome"),
            ),
            TextField(
              controller: pesoController,
              decoration: InputDecoration(labelText: "Peso (kg)"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: alturaController,
              decoration: InputDecoration(labelText: "Altura (cm)"),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calcularIMC,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: Text("CALCULAR"),
            ),
            SizedBox(height: 20),
            Text(
              resultado,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            )
          ],
        ),
      ),
    );
  }
}