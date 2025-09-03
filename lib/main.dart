import 'package:bmi_calculator/constant.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      home: const MyHomePage(title: 'BMI Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double _heightValue = 140;
  double _weightValue = 35;
  double bmiFinal = 0;
  String bmiMessage = "";

  void calculateBMI() {
    var heightInMeter = _heightValue / 100;
    var bmi = _weightValue / (heightInMeter * heightInMeter);
    bmiFinal = bmi;
    if (bmiFinal < 18.5) {
      bmiMessage = "Underweight";
    } else if (bmiFinal >= 18.5 && bmiFinal < 24.9) {
      bmiMessage = "Healthy Weight";
    } else if (bmiFinal >= 25 && bmiFinal < 29.9) {
      bmiMessage = "Overweight";
    } else {
      bmiMessage = "Obesity";
    }
    setState(() {
      bmiFinal;
      bmiMessage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent.shade200,
        title: Center(
          child: Text(widget.title, style: TextStyle(color: Colors.white)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ReusableContainer(
              colors: Colors.blueAccent.shade200,
              customWidgets: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text("Height", style: GoogleFonts.dangrek(textStyle: textStyle)),
                  ),
                  Slider(
                    value: _heightValue,
                    min: 100,
                    max: 200,
                    onChanged: (double value) {
                      setState(() {
                        _heightValue = value;
                      });
                      calculateBMI();
                    },
                  ),
                  Text("${_heightValue.toInt()} cm", style: GoogleFonts.dangrek(textStyle: textStyle)),
                ],
              ),
            ),
            SizedBox(height: 20),
            ReusableContainer(
              colors: Colors.blueAccent.shade200,
              customWidgets: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text("Weight", style: GoogleFonts.dangrek(textStyle: textStyle)),
                  ),
                  Slider(
                    value: _weightValue,
                    min: 30.0,
                    max: 150.0,
                    onChanged: (double value) {
                      setState(() {
                        _weightValue = value;
                      });
                      calculateBMI();
                    },
                  ),
                  Text("${_weightValue.toInt()} kg", style: GoogleFonts.dangrek(textStyle: textStyle)),
                ],
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: MaterialButton(
                color: Colors.grey,
                onPressed: () {
                  setState(() {
                    calculateBMI();
                  });
                },
                child: Text("Calculate BMI", style: GoogleFonts.dangrek(textStyle: textStyle)),
              ),
            ),
            const SizedBox(height: 20),
            if (bmiFinal > 0)
              Center(
                child: Text("Your BMI: ${bmiFinal.toInt()}", style: GoogleFonts.dangrek(textStyle: bmiTextStyle)),
              ),
            if (bmiFinal > 0)
              Center(
                child: Text("You are: $bmiMessage", style: GoogleFonts.dangrek(textStyle: bmiTextStyle)),
              ),
          ],
        ),
      ),
    );
  }
}

class ReusableContainer extends StatelessWidget {
  const ReusableContainer({super.key, required this.colors, required this.customWidgets});

  final Widget customWidgets;
  final Color colors;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 175,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(color: colors, borderRadius: BorderRadius.circular(10)),
      child: customWidgets,
    );
  }
}
