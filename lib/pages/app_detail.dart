import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'dart:convert';
import '../providers/app_detail_provider.dart';
import 'clarify_app.dart';

class AppDetailPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appDetail = ref.watch(appDetailProvider);
    final Map<String, dynamic> json = appDetail.extra;

    return Scaffold(
      appBar: AppBar(
        title: Text("App Detail"),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => ClarifyAppPage(jsonData: Map<String, dynamic>.from(json))
,
              ));
            },
            icon: Icon(Icons.edit_note, color: Colors.white),
            label: Text("Clarify App", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('🧩 Clarify Tree: ${json['tree_id'] ?? 'N/A'}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    SizedBox(height: 16),
                    for (final step in (json['steps'] ?? []) as List<dynamic>) _buildStep(step),
                    SizedBox(height: 24),
                    Text('📦 状态: ${json['status'] ?? '-'}', style: TextStyle(color: Colors.white)),
                    Text('🆚 版本: ${json['version'] ?? '-'}', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(Map<String, dynamic> step) {
    final label = step['label'] ?? step['id'];
    final question = step['question'] ?? '';
    final answers = step['answers'];
    final answerSource = step['answer_source'] ?? '';
    final titleStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orangeAccent);
    final subtitleStyle = TextStyle(fontSize: 14, color: Colors.white70);
    final itemStyle = TextStyle(color: Colors.white);

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('🔹 $label', style: titleStyle),
          SizedBox(height: 4),
          Text(question, style: subtitleStyle),
          SizedBox(height: 6),
          if (answerSource.isNotEmpty)
            Text('📌 来源：$answerSource', style: TextStyle(fontSize: 12, color: Colors.white38)),

          if (answers is List)
            ...answers.map<Widget>((a) {
              if (a is String) return Text('• $a', style: itemStyle);
              if (a is Map) return _buildKeyValueList(Map<String, dynamic>.from(a));
              return Text(a.toString(), style: itemStyle);
            }).toList(),
        ],
      ),
    );
  }

  Widget _buildKeyValueList(Map<String, dynamic> data) {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: data.entries.map<Widget>((e) {
          final key = e.key;
          final value = e.value;
          final keyStyle = TextStyle(color: Colors.white70);
          final valStyle = TextStyle(color: Colors.white);

          if (value is List) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• $key:', style: keyStyle),
                ...value.map((v) => Text('   - $v', style: valStyle)),
              ],
            );
          } else {
            return Text('• $key: $value', style: valStyle);
          }
        }).toList(),
      ),
    );
  }
}
