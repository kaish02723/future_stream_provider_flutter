import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:future_stream_provider/home_page_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var ageUpdateProvider=Provider.of<HomeProvider>(context);
    var futureNameProvider = Provider.of<String>(context);
    var streamCounterProvider = Provider.of<int>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Future/Stream Provider"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Name :- $futureNameProvider"),
            Text("Counter :- $streamCounterProvider"),
            SizedBox(height: 50,),
            Text("Default Age: -${ageUpdateProvider.age}"),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: () {
              ageUpdateProvider.updateAge();
            }, child: Text("Update Age"))
          ],
        ),
      ),
    );
  }
}
