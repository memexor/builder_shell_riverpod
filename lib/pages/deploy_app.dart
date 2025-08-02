import 'package:flutter/material.dart';

class DeployAppPage extends StatefulWidget {
  @override
  _DeployAppPageState createState() => _DeployAppPageState();
}

class _DeployAppPageState extends State<DeployAppPage> {
  final _appIdController = TextEditingController();
  final _envController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Deploy App', style: TextStyle(fontSize: 28)),
            SizedBox(height: 20),
            TextField(controller: _appIdController, decoration: InputDecoration(labelText: "App ID")),
            SizedBox(height: 20),
            TextField(controller: _envController, decoration: InputDecoration(labelText: "Environment")),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                print("Deploy App: ${_appIdController.text}");
              },
              child: Text("Deploy"),
            ),
          ],
        ),
      ),
    );
  }
}
