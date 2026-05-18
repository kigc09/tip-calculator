import 'package:flutter/material.dart';

class HomePage extends StatefulWidget{
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Creating a text controller to later retrieve the current value of the TextField
  TextEditingController billAmountController = TextEditingController();
  TextEditingController tipAmountController = TextEditingController();
  TextEditingController amountPeopleController = TextEditingController();

  // Stores the results
  double tipAmount = 0.0;
  double totalAmount = 0.0;
  int people = 1;

  /*
    Function used to calculate the tip results
    If a user enters a letter it coverts it to a number and if it fails to convert it to a number it returns 0

    The tip is calculated by getting the bill amount multiplying by the users tip percent amount.
    The total is calculated by adding the billAmount and tip calculated.

    setState() is then used to notify the internal state of changes
    The amount of people splitting the bill is stored in people:

    If multiple people are splitting the bill it will calculate the tip Amount & total amount that will be split
    else it calculates the tip amount & total amount
   */
  void _calculateTip(){
    double billAmount = double.tryParse(billAmountController.text) ?? 0;
    double tipPercentAmount = double.tryParse(tipAmountController.text) ?? 0;
    int amountPeople = int.tryParse(amountPeopleController.text) ?? 1;

    double tipCalculated = billAmount * (tipPercentAmount/100);
    double calculatedTotal = billAmount + tipCalculated;

    setState(() {
      people = amountPeople;
      if (people > 1) {
        tipAmount = tipCalculated / amountPeople;
        totalAmount = calculatedTotal / amountPeople;
      } else {
        tipAmount = tipCalculated;
        totalAmount = calculatedTotal;
      }
    });
  }

  /*
    This function clears the text boxes & resets the variables
  */
  void _resetTip(){
    billAmountController.clear();
    tipAmountController.clear();
    amountPeopleController.clear();

    setState(() {
      tipAmount = 0.0;
      totalAmount = 0.0;
      people = 1;
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "K Gar Tip Calculator",
          style: TextStyle(fontSize: 15.0),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Padding(
            padding: EdgeInsets.all(20.0),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: <Widget>[
                Text(
                  'Tip Calculator',
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight:FontWeight.bold,
                  ),
                ),

                SizedBox(height: 30),

                Text(
                  'Bill Total: ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:FontWeight.bold,
                  ),
                ),

                TextField(
                  controller: billAmountController,
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                    fontSize: 25,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  'Tip %: ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:FontWeight.bold,
                  ),
                ),

                TextField(
                  controller: tipAmountController,
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                    fontSize: 25,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  'Amount of People: ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:FontWeight.bold,
                  ),
                ),

                TextField(
                  controller: amountPeopleController,
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                    fontSize: 18,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,

                    ),
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  people > 1 ?
                  'Tip Amount per Person: \$' + tipAmount.toStringAsFixed(2) :
                  'Tip Amount: \$' + tipAmount.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  people > 1 ?
                  'Total Amount per Person: \$' + totalAmount.toStringAsFixed(2) :
                  'Total Amount: \$ '  + totalAmount.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: <Widget>[
                    SizedBox(
                      width: 150,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: _calculateTip,
                        child: Text('Calculate Tip',
                          style: TextStyle(
                            fontSize: 18.0,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 90,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: _resetTip,
                        child: Text('Reset',
                          style: TextStyle(
                            fontSize: 22.0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}