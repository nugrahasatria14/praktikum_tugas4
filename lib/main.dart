import 'package:flutter/material.dart';

void main() {
  runApp(KalkulatorBMI());
}

class KalkulatorBMI extends StatelessWidget {
  const KalkulatorBMI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TampilanKalkulatorbmi(),
    );
  }
}




class TampilanKalkulatorbmi extends StatefulWidget {
  const TampilanKalkulatorbmi({super.key});

  @override
  State<TampilanKalkulatorbmi> createState() => _TampilanKalkulatorbmiState();
}

class _TampilanKalkulatorbmiState extends State<TampilanKalkulatorbmi> {
final _beratcontroller = TextEditingController();
final _tinggicontroller = TextEditingController();

double? _hasilbmi;
String _komentar = "Masukan Nilai";

void hasil (){

  final double berat = double.tryParse(_beratcontroller.text)?? 0;
  final double tinggiInCm = double.tryParse(_tinggicontroller.text)?? 0;

  setState(() {
  if(berat > 0 && tinggiInCm >0){

    final double tinggiInM = tinggiInCm /100;
    final double bmi = berat / (tinggiInM*tinggiInM);
    _hasilbmi =bmi;

  if(bmi < 18.5){
    _komentar = "ceking";
  }else if (bmi < 25){
    _komentar = "normal kamaru";
  }else if(bmi < 30){
    _komentar = "kamu gendut";
  }else {
    _komentar = "obesitas";
  }

  }else {
    _komentar = "Masukan data yang valid";
  }
  });

  

}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            TextField(
              controller: _beratcontroller,
            ),
            TextField(
              controller: _tinggicontroller,
            ),
            SizedBox(height: 20,),

            ElevatedButton(
              onPressed: hasil, 
              child: Text("Hitung BMI")
              ),

            SizedBox(height: 30,),

            Text("Hasil"),

          Container(
            child: Column(
              children: [
                Text(
                  _hasilbmi?.toStringAsFixed(1)?? "--"
                ),

                Text(
                  _komentar
                ),
              ],
            ),
          ),

          ],
        ),
      ),
    );
  }
}