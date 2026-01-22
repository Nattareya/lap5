import 'package:flutter/material.dart';

class Secondpage extends StatelessWidget {
  final String name;
  final String lastname;
  final double bmi;
  final double bmr;

  const Secondpage({
    super.key,
    required this.name,
    required this.lastname,
    required this.bmi,
    required this.bmr,
  });

  String bmiResult(double bmi) {
    if (bmi < 18.5) {
      return "ผอม";
    } else if (bmi < 25) {
      return "ปกติ";
    } else if (bmi < 30) {
      return "ท้วม";
    } else {
      return "อ้วน";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Result Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "ชื่อ: $name $lastname",
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),

            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "BMI: ${bmi.toStringAsFixed(2)}",
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text(
                      "สถานะ: ${bmiResult(bmi)}",
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "BMR: ${bmr.toStringAsFixed(0)} kcal/day",
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}
