import 'package:flutter/material.dart';

import 'numberBuild.dart';
class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _output = "0";
  String _input = "0";
  String _operator = "";
  double num1 = 0;
  double num2 = 0;
  void buttonPress(String value){
    print("int value $value");
    setState(() {
      if(value == "C"){
         _output = "0";
         _input = "0";
         _operator= "";
          num1 = 0;
          num2 = 0;


      }else if(value == "="){
        num2 = double.parse(_input);
        if(_operator == "+"){
          _output =(num1 + num2).toString();
        }else if(_operator == "x"){
          _output = (num1 * num2).toString();
        }else if(_operator == "-"){
          _output = (num1 - num2).toString();
        }else if(_operator == "÷"){

          _output =num2 == 0 ?  (num1 / num2).toString(): "Error";
          _output =num1 == 0 ?  (num1 / num2).toString(): "Error";
        }

      }else if(["+","x","-","÷"].contains(value)){
        num1 = double.parse(_input);
        _operator = value;
        _input = "";
      }else{
        if(_input == "0"){
          _input = value;
        }else{
          _input += value; 
        }
        _output = _input;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [


                  (_operator.isNotEmpty && _input.isNotEmpty) ?
                  Text("$num1 $_operator $num2",style: TextStyle(
                      fontSize: 25,
                      color: Colors.grey,

                    ),): SizedBox(),
                  SizedBox(height: 10,),



                  Text(
                    _output,
                    style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 55,
                  ),),
                ],
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.2),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              )
            ),
            child:Column(

              children: [
                Container(
                  margin: EdgeInsets.only(bottom:25,top: 20),
                  padding: EdgeInsets.only(left: 5,right: 5),
                  child:Column(
                    children: [
                      Row(
                        children: [
                          numberBuild(onClick: ()=>buttonPress("7"), number: "7"),
                          numberBuild(onClick: ()=>buttonPress("8"), number: "8"),
                          numberBuild(onClick: ()=>buttonPress("9"), number: "9"),
                          numberBuild(onClick: ()=>buttonPress("÷"), number: "÷",bgcolor: Colors.orange,textColor: Colors.white,),

                        ],
                      ),
                      Row(
                        children: [
                          numberBuild(onClick: ()=>buttonPress("4"), number: "4"),
                          numberBuild(onClick: ()=>buttonPress("5"), number: "5"),
                          numberBuild(onClick: ()=>buttonPress("6"), number: "6"),
                          numberBuild(onClick: ()=>buttonPress("x"), number: "x",bgcolor: Colors.orange,textColor: Colors.white,),

                        ],
                      ),
                      Row(
                        children: [
                          numberBuild(onClick: ()=>buttonPress("1"), number: "1"),
                          numberBuild(onClick: ()=>buttonPress("2"), number: "2"),
                          numberBuild(onClick: ()=>buttonPress("3"), number: "3"),
                          numberBuild(onClick: ()=>buttonPress("-"), number: "-",bgcolor: Colors.orange,textColor: Colors.white,),

                        ],
                      ),
                      Row(
                        children: [
                          numberBuild(onClick: ()=>buttonPress("C"), number: "C",textColor: Colors.red,),
                          numberBuild(onClick: ()=>buttonPress("0"), number: "0"),
                          numberBuild(onClick: ()=>buttonPress("="), number: "="),
                          numberBuild(onClick: ()=>buttonPress("+"), number: "+",bgcolor: Colors.orange,textColor: Colors.white,),

                        ],
                      ),
                    ],
                  ),
                )



              ],
            ),
          )

        ],

      )

    );
  }
}


