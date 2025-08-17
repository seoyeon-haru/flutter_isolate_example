import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: SizedBox.square(
          dimension: 200,
          child: CircularProgressIndicator(
            strokeWidth: 20,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // 30MB 대용량 JSON 불러와서 객체화
          final userString = await rootBundle.loadString('assets/30mb.json');
          final users = await compute(decodeData, userString);
          print(users.length);
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

List<User> decodeData(String jsonString) {
  final decodedData = jsonDecode(jsonString);
  final users = List.from(decodedData).map((e) => User.fromJson(e)).toList();
  return users;
}

// {"name":"Alford Bauch",
// "email":"mitchell.cleve@hermann.com",
//"address":"486 Iva Ramp\nLake Kiel, DC 52442-9317",
//"phone":"603.360.7823 x6895",
// "website":"https://examplefile.com"},

class User {
  User({
    required this.name,
    required this.email,
    required this.address,
    required this.phone,
    required this.website,
  });

  final String name;
  final String email;
  final String address;
  final String phone;
  final String website;

  User.fromJson(Map<String, dynamic> map)
      : this(
          name: map['name'],
          email: map['email'],
          address: map['address'],
          phone: map['phone'],
          website: map['website'],
        );
}
