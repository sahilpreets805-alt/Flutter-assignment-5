import 'package:flutter/material.dart';
import 'HomeScreen.dart';
void main() => runApp(BmiCalculation());
    class BmiCalculation extends StatelessWidget {
      const BmiCalculation({super.key});
      @override
      Widget build(BuildContext context) {
         return MaterialApp(
          home: HomeScreen(),
        );
      }
    }
    