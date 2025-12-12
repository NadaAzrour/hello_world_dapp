import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hello_world/contract_linking.dart';
import 'package:hello_world/helloUI.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider permet à toute l'app d'accéder au contrat
    return ChangeNotifierProvider<ContractLinking>(
      create: (_) => ContractLinking(),
      child: MaterialApp(
        title: "Hello World",
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: Colors.cyan[400],
        ),
        home: HelloUI(),
      ),
    );
  }
}