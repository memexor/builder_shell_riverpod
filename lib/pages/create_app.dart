import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../providers/shell_index_provider.dart';
import '../providers/app_detail_provider.dart';

class CreateAppPage extends ConsumerStatefulWidget {
  @override
  _CreateAppPageState createState() => _CreateAppPageState();
}

class _CreateAppPageState extends ConsumerState<CreateAppPage> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  bool _isLoading = false;
  String? _error;

  Future<void> _createApp() async {
    final name = _nameController.text.trim();
    final description = _descController.text.trim();

    if (name.isEmpty || description.isEmpty) {
      setState(() => _error = "App Name and Description are required.");
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      const baseUrl = 'http://wwww.memexor.com:8000'; // <- Replace with your real backend URL
      final response = await http.post(
        Uri.parse(baseUrl+'/clarify/init'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'app_name': name, 'description': description}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        ref.read(appDetailProvider.notifier).state = AppDetail.fromJson(data);
        ref.read(shellIndexProvider.notifier).state = 5;
      } else {
        setState(() => _error = 'API returned status \${response.statusCode}');
      }
    } catch (e) {
      setState(() => _error = 'Request failed: \$e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Create App', style: TextStyle(fontSize: 28)),
            SizedBox(height: 20),
            TextField(controller: _nameController, decoration: InputDecoration(labelText: "App Name")),
            SizedBox(height: 20),
            TextField(controller: _descController, decoration: InputDecoration(labelText: "App Description"), maxLines: 4),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _isLoading ? null : _createApp,
              child: Text(_isLoading ? "Creating..." : "Create App"),
            ),
            if (_error != null) ...[
              SizedBox(height: 20),
              Text(_error!, style: TextStyle(color: Colors.red)),
            ]
          ],
        ),
      ),
    );
  }
}