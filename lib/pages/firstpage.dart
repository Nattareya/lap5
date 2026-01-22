import 'package:flutter/material.dart';
import 'package:lap5/pages/secondpage.dart';

class Firstpage extends StatefulWidget {
  const Firstpage({super.key});

  @override
  State<Firstpage> createState() => _FirstpageState();
}

class _FirstpageState extends State<Firstpage> {
  final TextEditingController weightCtrl = TextEditingController();
  final TextEditingController heightCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();

  String gender = "male";
  double? bmi;
  double? bmr;

  void calculate() {
    double weight = double.parse(weightCtrl.text);
    double heightCm = double.parse(heightCtrl.text);
    double age = double.parse(ageCtrl.text);

    double heightM = heightCm / 100;

    setState(() {
      // BMI
      bmi = weight / (heightM * heightM);

      // BMR
      if (gender == "male") {
        bmr = 66 + (13.7 * weight) + (5 * heightCm) - (6.8 * age);
      } else {
        bmr = 655 + (9.6 * weight) + (1.8 * heightCm) - (4.7 * age);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI & BMR Calculator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: weightCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "น้ำหนัก (kg)",
              ),
            ),
            TextField(
              controller: heightCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "ส่วนสูง (cm)",
              ),
            ),
            TextField(
              controller: ageCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "อายุ (ปี)",
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: RadioListTile(
                    title: const Text("ชาย"),
                    value: "male",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value!;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    title: const Text("หญิง"),
                    value: "female",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value!;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: calculate,
              child: const Text("คำนวณ"),
            ),

            const SizedBox(height: 20),

            if (bmi != null && bmr != null)
              Column(
                children: [
                  Text(
                    "BMI = ${bmi!.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 18),
                  ),
                  Text(
                    "BMR = ${bmr!.toStringAsFixed(0)} kcal/day",
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),

            const Spacer(),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Secondpage( name: "nattareya",
                      lastname: "mai",
                      bmi: bmi!,
                      bmr: bmr!,)
                    
                  ),
                );
              },
              child: const Text("ไปหน้า SecondPage"),
            ),
          ],
        ),
      ),
    );
  }
}