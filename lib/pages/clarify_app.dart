import 'package:flutter/material.dart';
import 'dart:convert';

class ClarifyAppPage extends StatefulWidget {
  final Map<String, dynamic> jsonData;

  ClarifyAppPage({required this.jsonData});

  @override
  _ClarifyAppPageState createState() => _ClarifyAppPageState();
}

class _ClarifyAppPageState extends State<ClarifyAppPage> with TickerProviderStateMixin {
  late List steps;
  final Map<String, String> userAnswers = {};

  @override
  void initState() {
    super.initState();
    steps = widget.jsonData['steps'] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: steps.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Clarify App"),
          bottom: TabBar(
            isScrollable: true,
            tabs: steps.map<Widget>((s) => Tab(text: s['label'])).toList(),
          ),
        ),
        body: TabBarView(
          children: steps.map<Widget>((step) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(step['question'], style: TextStyle(fontSize: 18)),
                  SizedBox(height: 20),
                  TextField(
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "请输入...",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (val) => userAnswers[step['id']] = val,
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("📝 Clarify Answers:");
            print(jsonEncode(userAnswers));
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Clarify 数据已打印")));
          },
          child: Icon(Icons.check),
        ),
      ),
    );
  }
}
