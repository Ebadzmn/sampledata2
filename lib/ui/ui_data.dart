import 'package:flutter/material.dart';

class UiData extends StatefulWidget {
  const UiData({super.key});

  @override
  State<UiData> createState() => _UiDataState();
}

class _UiDataState extends State<UiData> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expended'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Email"),
          SizedBox(height: 29),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Expanded(
              child: TextFormField(
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
            ),
          ),
          SizedBox(height: 16),
          Text("Password"),
          SizedBox(height: 8),
          Expanded(
            child: TextFormField(
              decoration: InputDecoration(border: OutlineInputBorder()),
              obscureText: true,
            ),
          ),
        ],
      )


    );
  }
}
