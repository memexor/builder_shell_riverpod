import 'package:flutter/material.dart';

class AppListPage extends StatelessWidget {
  final List<Map<String, String>> mockApps = [
    {'name': 'Weather Pro', 'description': 'Weather tracking app'},
    {'name': 'NoteX', 'description': 'Secure note-taking tool'},
    {'name': 'TravelMate', 'description': 'Trip planner and organizer'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('App List', style: TextStyle(fontSize: 28)),
          SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              itemCount: mockApps.length,
              separatorBuilder: (_, __) => Divider(color: Colors.white24),
              itemBuilder: (context, index) {
                final app = mockApps[index];
                return ListTile(
                  title: Text(app['name']!, style: TextStyle(color: Colors.white)),
                  subtitle: Text(app['description']!, style: TextStyle(color: Colors.white70)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
