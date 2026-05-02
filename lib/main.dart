import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculador de Média',
      theme: ThemeData(
        primarySwatch: Colors.green,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF32A041),
          foregroundColor: Colors.white,
        ),
      ),
      home: const CalculadoraMedia(),
    );
  }
}

class CalculadoraMedia extends StatefulWidget {
  const CalculadoraMedia({super.key});

  @override
  State<CalculadoraMedia> createState() => _CalculadoraMediaState();
}

class _CalculadoraMediaState extends State<CalculadoraMedia> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _n1Controller = TextEditingController();
  final TextEditingController _n2Controller = TextEditingController();
  final TextEditingController _n3Controller = TextEditingController();

  String _resultadoNome = "";
  String _resultadoEmail = "";
  String _resultadoNotas = "";
  String _resultadoMedia = "";
  Color _corMedia = const Color(0xFF32A041);

  void _calcular() {
    setState(() {
      double n1 = double.tryParse(_n1Controller.text) ?? 0;
      double n2 = double.tryParse(_n2Controller.text) ?? 0;
      double n3 = double.tryParse(_n3Controller.text) ?? 0;
      double media = (n1 + n2 + n3) / 3;

      _resultadoNome = _nomeController.text;
      _resultadoEmail = _emailController.text;
      _resultadoNotas = "${n1.toStringAsFixed(1)} - ${n2.toStringAsFixed(1)} - ${n3.toStringAsFixed(1)}";
      _resultadoMedia = media.toStringAsFixed(1);

      _corMedia = media < 6.0 ? const Color(0xFFE40513) : const Color(0xFF32A041);
    });
  }

  void _limpar() {
    setState(() {
      _nomeController.clear();
      _emailController.clear();
      _n1Controller.clear();
      _n2Controller.clear();
      _n3Controller.clear();
      _resultadoNome = "";
      _resultadoEmail = "";
      _resultadoNotas = "";
      _resultadoMedia = "";
      _corMedia = const Color(0xFF32A041);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avaliação 3 D2DM1 2026 1.2'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.calculate, color: Color(0xFF32A041), size: 28),
                const SizedBox(width: 8),
                const Text(
                  "CALCULADOR DE MÉDIA",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _nomeController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                  labelText: "NOME",
                  border: OutlineInputBorder()
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                  labelText: "E-mail",
                  border: OutlineInputBorder()
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(child: _buildNotaField("Nota 1", _n1Controller)),
                const SizedBox(width: 10),
                Expanded(child: _buildNotaField("Nota 2", _n2Controller)),
                const SizedBox(width: 10),
                Expanded(child: _buildNotaField("Nota 3", _n3Controller)),
              ],
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calcular,
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF32A041),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15)
                ),
                child: const Text("CALCULAR MÉDIA",
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),

            const SizedBox(height: 20),
            const Text("Resultado:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),

            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 16),
                children: [
                  const TextSpan(text: "Nome: "),
                  TextSpan(text: _resultadoNome,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 16),
                children: [
                  const TextSpan(text: "E-mail: "),
                  TextSpan(text: _resultadoEmail,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 16),
                children: [
                  const TextSpan(text: "Notas: "),
                  TextSpan(text: _resultadoNotas,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 16),
                children: [
                  const TextSpan(text: "Média: "),
                  TextSpan(text: _resultadoMedia,
                      style: TextStyle(fontWeight: FontWeight.bold, color: _corMedia)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _limpar,
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE40513),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15)
                ),
                child: const Text("APAGAR OS CAMPOS",
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotaField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder()
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
    );
  }
}