import 'package:fifth_project/constant.dart';
import 'package:flutter/material.dart';
import 'resultscreen.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int heightSlider =120;
  int weight =30;
  int age =10;
  Color? malecolor = Colors.teal[700];
  Color? femalecolor = Colors.teal[700];
  void bmicalculator()
  {
    var heightInMeter = heightSlider/100;
    var  bmi = weight/(heightInMeter * heightInMeter);
    print(bmi.round());
    Navigator.push(context, MaterialPageRoute(builder: (context) => resultscreen(bmiresult: bmi.round())));
  }

  void selectedGender(bool gender){
    if(gender){
    setState(() {
          malecolor = Colors.teal[900];
          femalecolor = Colors.teal[700];
      });
      }
    else
      {
        setState(() {
          malecolor = Colors.teal[700];
          femalecolor = Colors.grey[400];
        });
      }

  }
  addsubage(bool Aged){
    if (Aged){
      setState(() {
        age++;
      });
    }
    else{
        setState(() {
          age--;
        });
    }
  }
  weightt(bool Weight){
    if(Weight){
      setState(() {
        weight++;
      });
    }
    else{
      setState(() {
        weight--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       centerTitle: true,
       backgroundColor: Colors.teal[900],
       title: Text("BMI Calculator",style: TextStyle(fontSize: 20,color: Colors.white),),
     ), //appbar
      body:
      SafeArea(child:
      Column(
        children: [
          Expanded(child: Row(
            children: [
              Expanded(child: GestureDetector(
                onTap: ()
                {
                    selectedGender(true);

                },
                child: ReusableCard(
                  color: malecolor,
                  childcard: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 40, 10, 40),
                    child: Column(
                      children: [
                        FaIcon(FontAwesomeIcons.mars,color: Colors.lightBlueAccent[100],size: 55,),
                        Text("Male",style: textstyle),
                      ],
                    ),
                  ),
                ),
              ),),
              Expanded(child: GestureDetector(
              onTap: () {
                selectedGender(false);
                   },
                child: ReusableCard(
                color: femalecolor,
                  childcard: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 40, 10, 40),
                    child: Column(
                      children: [FaIcon(FontAwesomeIcons.venus,color: Colors.pinkAccent[100],size: 55,),
                        Text("Female",style: textstyle),
                      ],
                    ),
                  ),
                ),
              ),),
            ],
          ),
          ),
          Expanded(
            child: ReusableCard(
              childcard:
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("Height",style: textstyle,),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                image: DecorationImage(image: AssetImage("images/height.png"),),
                               ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("${heightSlider}",style: TextStyle(fontSize: 30,color: Colors.white),),
                          Text("cm",style: TextStyle(fontSize: 30,color: Colors.white),),
                        ],
                      ),
                      Slider(
                          min:120,
                          max:200,
                          value: heightSlider.toDouble(),
                        activeColor: Colors.white,
                        inactiveColor: Colors.white70,
                        thumbColor: Colors.pinkAccent[200],
                        onChanged: (double value){
                            setState(() {
                              heightSlider=value.toInt();
                            });
                      },
                      ),
                    ],
                  ),
                ),
            ),
          ),
    Expanded(child: Row(
    children: [
    Expanded(child: ReusableCard(
      childcard:
      Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text("Weight",style: textstyle),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${weight}",style: numstyle),
                Padding(
                  padding: const EdgeInsets.only(left: 4.0),
                  child: Text("kg",style: numstyle),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Roundbutton(
                  icon: FontAwesomeIcons.subtract,
                  onPressed: () {
                    setState(() {
                      weightt(false);
                    });
                  },
                ),
                Roundbutton(
                  icon: FontAwesomeIcons.add,
                onPressed: () {
                    setState(() {
                      weightt(true);
                    });
                },
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    ),
    Expanded(child: ReusableCard(
      childcard: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text("Age",style: textstyle),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${age}",style: numstyle),
                Padding(
                  padding: const EdgeInsets.only(left: 4.0),
                  child: Text("yrs",style: numstyle),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Roundbutton(icon: FontAwesomeIcons.subtract,
                  onPressed: (){
                    setState(() {
                      addsubage(false);
                    });
                  },
                ),
                Roundbutton(icon: FontAwesomeIcons.add,
                  onPressed: (){
                  setState(() {
                    addsubage(true);
                  });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    ),),
    ],
    ),
    ),
    Padding(
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 32),
      child: GestureDetector(
        onTap: (){
          bmicalculator();
        },
        child: Container(
          height: 80,
          width: double.infinity,
        decoration: BoxDecoration(
        color: Colors.pinkAccent[200],
        border:Border.all(color: Colors.white,width: 2),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
        offset: Offset(0, 4),
            blurRadius: 3,
            color:Colors.black38,
        ),
        ],
        ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(child: Text("Calculate BMI",style: TextStyle(fontSize: 38,color: Colors.white),)),
          ),
        ),
      ),
    ),
        ],
      ),
      ),
      backgroundColor: Colors.grey[300],
    );//scaffold
  }
}

class ReusableCard extends StatelessWidget {
  ReusableCard({required this.childcard, this.color
  });
     final Widget childcard;
     final Color? color;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: childcard,
        decoration: BoxDecoration(
          color: color ?? Colors.teal[700],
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
      ),
    );
  }
}
class Roundbutton extends StatelessWidget {
   const Roundbutton({super.key, required this.icon, required this.onPressed});
final IconData icon;
final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: RawMaterialButton(onPressed: onPressed,
        child: Icon(icon,size: 40,color: Colors.white),
        constraints: BoxConstraints(minHeight:56,minWidth: 56),
        shape: CircleBorder(side: BorderSide(color: Colors.white,width: 2,)),
        fillColor: Colors.pinkAccent[200],
        elevation: 8,
      ),
    );
  }
}

