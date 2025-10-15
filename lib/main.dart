import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorBMI());
}

class KalkulatorBMI extends StatelessWidget {
  const KalkulatorBMI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const TampilanKalkulatorBMI(),
    );
  }
}

class TampilanKalkulatorBMI extends StatefulWidget {
  const TampilanKalkulatorBMI({super.key});

  @override
  State<TampilanKalkulatorBMI> createState() => _TampilanKalkulatorBMIState();
}

class _TampilanKalkulatorBMIState extends State<TampilanKalkulatorBMI> {
  final _beratController = TextEditingController();
  final _tinggiController = TextEditingController();

  double? _hasilBMI;
  String _komentar = "Masukkan data Anda";
  String _jenisKelamin = "Laki-laki";

  void _hitungBMI() {
    final double berat = double.tryParse(_beratController.text) ?? 0;
    final double tinggiInCm = double.tryParse(_tinggiController.text) ?? 0;

    setState(() {
      if (berat > 0 && tinggiInCm > 0) {
        final double tinggiInM = tinggiInCm / 100;
        final double bmi = berat / (tinggiInM * tinggiInM);
        _hasilBMI = bmi;

        if (_jenisKelamin == "Laki-laki") {
          if (bmi < 18.5) {
            _komentar = "Kurus (Pria)";
          } else if (bmi < 25) {
            _komentar = "Normal (Pria)";
          } else if (bmi < 30) {
            _komentar = "Gemuk (Pria)";
          } else {
            _komentar = "Obesitas (Pria)";
          }
        } else {
          if (bmi < 18) {
            _komentar = "Kurus (Wanita)";
          } else if (bmi < 24) {
            _komentar = "Normal (Wanita)";
          } else if (bmi < 29) {
            _komentar = "Gemuk (Wanita)";
          } else {
            _komentar = "Obesitas (Wanita)";
          }
        }
      } else {
        _komentar = "Masukkan data yang valid!";
        _hasilBMI = null;
      }
    });
  }

  void _reset() {
    setState(() {
      _beratController.clear();
      _tinggiController.clear();
      _hasilBMI = null;
      _komentar = "Masukkan data Anda";
      _jenisKelamin = "Laki-laki";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text("Kalkulator BMI"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "Masukkan Data Anda",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: _beratController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Berat Badan (kg)",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.fitness_center),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: _tinggiController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Tinggi Badan (cm)",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.height),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Jenis Kelamin: "),
                        DropdownButton<String>(
                          value: _jenisKelamin,
                          items: const [
                            DropdownMenuItem(value: "Laki-laki", child: Text("Laki-laki")),
                            DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _jenisKelamin = value!;
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _hitungBMI,
                          icon: const Icon(Icons.calculate),
                          label: const Text("Hitung BMI"),
                        ),
                        OutlinedButton.icon(
                          onPressed: _reset,
                          icon: const Icon(Icons.refresh),
                          label: const Text("Reset"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),
            Card(
              color: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "Hasil BMI",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _hasilBMI != null ? _hasilBMI!.toStringAsFixed(1) : "--",
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _komentar,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
