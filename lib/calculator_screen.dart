import 'package:bmicalculator/widget/app_input_field.dart';
import 'package:flutter/material.dart';

enum HeightType {cm, feetInch}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {

  HeightType? heightType = HeightType.cm;
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _cmHeightController = TextEditingController();
  final TextEditingController _feetHeightController = TextEditingController();
  final TextEditingController _inchHeightController = TextEditingController();

  String _bmiResult = "";
  String? category;
  // condition wight(KG) /cm

  //1m == 100cm
  double? cmToM(){
    final cm = double.tryParse(_cmHeightController.text.trim());
    if (cm == null || cm<0) return null;
    return cm/100.0;
  }

  //1m == 0.0254
  double? feetInchtoM() {
    final feet = double.tryParse(_feetHeightController.text.trim());
    final inch = double.tryParse(_inchHeightController.text.trim());

    if (feet == null || feet < 0 || inch == null || inch < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid Data")),
      );
      return null;
    }

    final totalInch = (feet * 12) + inch;
    if (totalInch <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid Data")),
      );
      return null;
    }

    return totalInch * 0.0254; // convert inch → meter
  }


////Calculator

void _calculate() {
  final weight = double.tryParse(_weightController.text.trim());
  if (weight == null || weight <= 0) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid Data")));
    return;
  }

  final m = heightType == HeightType.cm? cmToM(): feetInchtoM();
  if(m == null){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid Data")));
  return;

  }

  final bmi = weight/(m*m);
final cat =  categoryResult(bmi);
setState(() {
  _bmiResult =bmi.toStringAsFixed(2);
  category = cat;
});


}

String categoryResult (double bmi){
    if (bmi <18.5) return "Underweight";
    if (bmi <25) return "Normal";
    if (bmi <30) return "Overweight";
    return "Obese";
}
////////////BMI result color function
  Color getBmiColor(String category) {
    switch (category) {
      case "Underweight":
        return Colors.blue;
      case "Normal":
        return Colors.green;
      case "Overweight":
        return Colors.orange;
      case "Obese":
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  ///


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,              // ← centers the title
        title: Text(
          'BMI Calculator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    body: ListView(
      padding: EdgeInsets.symmetric(horizontal:16.0),

      children: [
        const SizedBox(height: 16,),
        Text("Weight Unit"),
        const SizedBox(height: 16,),
           AppInputField(lableText:"Enter Wegight in KG",
            textInputType:TextInputType.number,
            controller: _weightController,
          ),

       const SizedBox(height: 20,),
          Text("Select Height Type"),
        const SizedBox(height: 8,),
          SegmentedButton<HeightType>(

              segments: [
                ButtonSegment<HeightType>(
                  label: Text("CM"),
                  value: HeightType.cm),

                ButtonSegment<HeightType>(
                    label: Text("Feet Inch"),
                    value: HeightType.feetInch),
              ], 
              selected: {heightType!},
            onSelectionChanged: (value){
                setState(() {
                  heightType = value.first;
                });
            },
          ),

        const SizedBox(height: 16,),
        Text("Height UNIT"),
        const SizedBox(height: 16,),
        if(heightType == HeightType.cm)...[
        AppInputField(lableText:"Enter Height in cm",
          textInputType:TextInputType.number,
          controller:_cmHeightController,
        ),
      ] else ...[
        Row(
          children: [
            Expanded(
              child: AppInputField(lableText:" Height Feet",
                textInputType:TextInputType.number,
                controller:_feetHeightController,
              ),
            ),
            const SizedBox(width: 16,),
            Expanded(
              child: AppInputField(lableText:"Heigh Inch",
                textInputType:TextInputType.number,
                controller:_inchHeightController,
              ),
            ),
          ],
        ),
      ],//else

        // /////////////
        const SizedBox(height: 16,),
        SizedBox(
          width: 20.0,
          height: 45,                // increase height
          child: ElevatedButton(
            onPressed: _calculate,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green, // button light green
              foregroundColor: Colors.white,      // text white
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              "Calculate BMI",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),


        /////////////

        const SizedBox(height: 16),

        Text(
          "BMI Result $_bmiResult",
          style: TextStyle(
            color: category == null ? Colors.black : getBmiColor(category!),   // change color here
            fontSize: 16,         // optional
          ),
        ),
        const SizedBox(height: 16),


        if (category != null)
          Text(
            "BMI Result $category",
            style: TextStyle(
              color: getBmiColor(category!), // change color here
              fontSize: 16,        // optional
            ),
          ),

      ],//childreen
    ),


    );
  }
}

