import 'package:flutter/material.dart';  // Imports Flutter's material design library for UI components like buttons and text fields.

void main() {  // The entry point of the app. This function runs first when the app starts.
  runApp(BMICalculator());  // Launches the app by calling the BMICalculator widget.
}

class BMICalculator extends StatelessWidget {
  const BMICalculator({super.key});
  // Defines the main app widget. StatelessWidget means it doesn't change state (no dynamic updates).
  @override
  Widget build(BuildContext context) {  // Builds the UI. This method returns the widget tree.
    return MaterialApp(  // The root of the app, providing material design theme and navigation.
      title: 'BMI Calculator',  // App title (shown in task manager).
      theme: ThemeData(  // Sets the app's color scheme.
        primarySwatch: Colors.blue,  // Blue theme.
      ),
      home: BMIScreen(),  // The main screen of the app (defined below).
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});
  // StatefulWidget allows the screen to update (e.g., when calculating BMI).
  @override
  BMIScreenState createState() => BMIScreenState();  // Creates the state object for this widget. (Now public, no lint warning.)
}

class BMIScreenState extends State<BMIScreen> {  // Renamed from _BMIScreenState to BMIScreenState (public class).
  final TextEditingController _heightController = TextEditingController();  // Controller for height input field (manages text input).
  final TextEditingController _weightController = TextEditingController();  // Controller for weight input field.
  String _result = '';  // Variable to store the BMI result text (starts empty).

  void _calculateBMI() {  // Function to calculate BMI when button is pressed.
    double height = double.tryParse(_heightController.text.trim()) ?? 0;  // Converts height text to number (in cm), defaults to 0 if invalid. Trims whitespace.
    double weight = double.tryParse(_weightController.text.trim()) ?? 0;  // Converts weight text to number (in kg), defaults to 0 if invalid. Trims whitespace.
    
    if (height <= 0 || weight <= 0) {  // Checks if inputs are valid (greater than 0).
      setState(() {
        _result = 'Please enter valid positive numbers for height and weight.';  // More specific error message.
      });
      return;
    }
    
    if (height < 50 || height > 250 || weight < 10 || weight > 500) {  // Checks for realistic ranges.
      setState(() {
        _result = 'Please enter realistic values (height: 50-250 cm, weight: 10-500 kg).';  // Error for unrealistic inputs.
      });
      return;
    }
    
    double bmi = weight / ((height / 100) * (height / 100));  // BMI formula: weight (kg) / [height (m)]^2. Converts cm to m by dividing by 100.
    String category;  // Variable for BMI category.
    if (bmi < 18.5) {
      category = 'Underweight';  // Categorizes based on standard BMI ranges.
    } else if (bmi < 25) {
      category = 'Normal';
    } else if (bmi < 30) {
      category = 'Overweight';
    } else {
      category = 'Obese';
    }
    setState(() {  // Updates the UI with new result. setState triggers a rebuild.
      _result = 'BMI: ${bmi.toStringAsFixed(1)} ($category)';  // Formats result with 1 decimal place and category (simplified precision).
    });
  }

  void _clearInputs() {  // New function to clear inputs and result.
    _heightController.clear();
    _weightController.clear();
    setState(() {
      _result = '';
    });
  }

  @override
  Widget build(BuildContext context) {  // Builds the UI for this screen.
    return Scaffold(  // Basic screen structure with app bar and body.
      appBar: AppBar(  // Top bar of the app.
        title: Text('BMI Calculator'),  // Title text.
      ),
      body: Padding(  // Adds padding around the content.
        padding: EdgeInsets.all(16.0),  // 16 pixels of padding on all sides.
        child: Column(  // Arranges children vertically (like a list).
          mainAxisAlignment: MainAxisAlignment.center,  // Centers content vertically for better layout.
          children: <Widget>[  // List of widgets inside the column.
            TextField(  // Input field for height.
              controller: _heightController,  // Links to the height controller.
              keyboardType: TextInputType.number,  // Shows number keyboard.
              decoration: InputDecoration(  // Styles the field (label, border).
                labelText: 'Height (cm)',  // Label above the field.
                hintText: 'e.g., 170',  // Added hint for user guidance.
              ),
            ),
            TextField(  // Input field for weight.
              controller: _weightController,  // Links to the weight controller.
              keyboardType: TextInputType.number,  // Shows number keyboard.
              decoration: InputDecoration(  // Styles the field.
                labelText: 'Weight (kg)',  // Label above the field.
                hintText: 'e.g., 70',  // Added hint for user guidance.
              ),
            ),
            SizedBox(height: 20),  // Adds vertical space (20 pixels).
            Row(  // New row to hold both buttons side by side.
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(  // Button to calculate BMI.
                  onPressed: _calculateBMI,  // Calls _calculateBMI when pressed.
                  child: Text('Calculate BMI'),  // Button text.
                ),
                ElevatedButton(  // New clear button.
                  onPressed: _clearInputs,  // Calls _clearInputs when pressed.
                  child: Text('Clear'),  // Button text.
                ),
              ],
            ),
            SizedBox(height: 20),  // More space.
            Text(  // Displays the result.
              _result,  // Shows the _result string.
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),  // Makes text larger and bold.
              textAlign: TextAlign.center,  // Centers the text.
            ),
          ],
        ),
      ),
    );
  }
}