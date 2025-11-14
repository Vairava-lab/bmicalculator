import 'package:flutter/material.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';

class Homepage extends StatefulWidget {
  const Homepage ({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  double? bmiValue;
TextEditingController heightController = TextEditingController();
TextEditingController weightController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
       body:bmiValue==null?buildInputUi():buildOutputUi(),
      ),
    );
  }
  
  Widget buildInputUi() {
    return Column(children: [TextField(
      controller: heightController,
          decoration: InputDecoration(hintText: "Height in cm"),
    ),
    TextField(
      controller: weightController,
          decoration: InputDecoration(hintText: "Weight in cm"),
    ),
    MaterialButton(onPressed: calculateBMI, child: Text("Calculate BMI"),)
    
    ],);
  }

  void calculateBMI() {
    //BMI Formula: weight (kg) / [height (m)]^2
    double h = double.tryParse(heightController.text)!/100;
    double w = double.tryParse(weightController.text)!;
    

    setState(() {
      bmiValue = w / (h*h);
    print("BMI : $bmiValue");
    });
    
  }


  Widget buildOutputUi() {
    return Column(
      children: [
        Text("$bmiValue"),


        LinearPercentIndicator(percent: 
        bmiValue! / 100),

        MaterialButton(
          color: const Color.fromARGB(255, 10, 88, 112),
          onPressed: checkAnother,
          child: Text("Check Another"),
        )
      ],
    );
  }

  void checkAnother() {
    setState(() {
heightController.text="";
weightController.text="";
bmiValue=null;
    });
  }
}