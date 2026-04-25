import 'package:flutter/material.dart';
import 'package:fifth_project/constant.dart';
class resultscreen extends StatefulWidget {
  const resultscreen({super.key, required this.bmiresult});
   final int bmiresult;
  @override
  State<resultscreen> createState() => _resultscreenState();
}

class _resultscreenState extends State<resultscreen> {
  var bmiColor = Colors.cyan[400];
  var bmiText = 'Normal';
  var imagepath = 'normal';
  void initState() {
    super.initState();
    uiupdate();
  }
  void uiupdate(){
    var bmi = widget.bmiresult;
    if(bmi<18){
      setState(() {
        bmiColor = Colors.cyan[400];
        bmiText = 'Underweight';
        imagepath = 'underweight';
      });
    }
    else if(bmi>=18 && bmi<=25)
      {
        setState(() {
          bmiColor = Colors.green[600];
          bmiText = 'Normal';
          imagepath = 'normal';
        });
      }
    else if(bmi>26 && bmi<=30){
      setState(() {
        bmiColor = Colors.orange[600];
        bmiText = 'Overweight';
        imagepath = 'overweight';
      });
    }
    else if(bmi >=36)
      {
        setState(() {
          bmiColor = Colors.red[700];
          bmiText = 'Obesity';
          imagepath = 'obesity';
        });
      }
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.teal[700],
        title: Text("RESULT",style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),),
      ),
      body: Center(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 150,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(28,8,24,4),
                    child: Text("YOUR BMI VALUE IS",style: textstyle.copyWith(fontSize: 30,color: Colors.pinkAccent[200],fontWeight: FontWeight.w400),),
                  ),
                  Text("${widget.bmiresult}",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.pinkAccent[200],)),
                  Text("${bmiText}",style: textstyle.copyWith(fontSize: 40,color: bmiColor,fontWeight: FontWeight.bold),),
                ],
              ),
            ),

             Padding(
               padding: const EdgeInsets.all(4.0),
               child: ClipRRect
                 (
                   borderRadius: BorderRadius.circular(30),
                   child: Image.asset('images/${imagepath}.png',height: 350, width: 350,fit: BoxFit.cover,)),
             ),

            Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 20, 8, 20),
                  child: Container(
                       height: 80,
                      width: 380,
                      decoration: BoxDecoration(
                          color: Colors.pinkAccent[200],
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.white,width: 2),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 3,
                              color: Colors.black45,
                              offset: Offset(0,4),
                            )
                          ]
                      ),
                      child:  Padding(
                        padding: const EdgeInsets.fromLTRB(32, 20, 32, 20),
                        child: GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Text("CALCUlATE BMI AGAIN",style: TextStyle(fontSize: 28,color: Colors.white,),)),
                      )),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[300],
    );

  }
}
