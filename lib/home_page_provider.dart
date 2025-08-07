import 'package:flutter/cupertino.dart';

class HomeProvider with ChangeNotifier {
  var age = 15;

  updateAge() {
    age = 19;
    notifyListeners();
  }

  static Future<String> getNameFuture() async {
    await Future.delayed(Duration(seconds: 3));
    return "Kaish Ansari";
  }

  static Stream<int> getCountStream() {
    return Stream.periodic(
      Duration(seconds: 3),
      (computationCount) => computationCount + 1,
    );
  }
}
