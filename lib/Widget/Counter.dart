import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

// This Is The State Full Widget Which Used My Dynamic UI
class ConunterApp extends StatefulWidget {
  const ConunterApp({super.key});

  @override
  State<ConunterApp> createState() => _ConunterAppState();
}



class _ConunterAppState extends State<ConunterApp> {
  int _Counter = 0;

//Function For Increment

void _IncrementCounter() {
setState(() {
  _Counter++;
});
}
void _DeincrementCounter() {
  setState(() {
 _Counter--;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App",
        style: TextStyle(
          fontWeight: FontWeight.bold
        ) ,),
        centerTitle: true,
        backgroundColor: Colors.blueAccent.shade200,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Your Current Count ",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(width: 10),
            Text(
              '${_Counter}',
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: Colors.lightBlueAccent.shade400,
              ),
            ),
            //Adding Button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              
              children: [
                ElevatedButton(
                  onPressed: _DeincrementCounter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue.shade200,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  child: Icon(
                    Icons.remove,
                    size: 30,
                    color: Colors.blueAccent.shade400,
                  ),
                ),
                        //SizedBox Add For Button Spacing In Horizontal Manner
                          SizedBox(width: 20),
                // Elevated Button For Adding
                ElevatedButton(
                  onPressed: _IncrementCounter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  child: Icon(
                    Icons.add,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
