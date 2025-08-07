import 'package:flutter/material.dart';
import 'package:future_stream_provider/home_page.dart';
import 'package:future_stream_provider/home_page_provider.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomeProvider(),),
        FutureProvider(create: (context) => HomeProvider.getNameFuture(), initialData: "Data Loading..."),
        StreamProvider(create: (context) => HomeProvider.getCountStream(), initialData: 0)
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}
