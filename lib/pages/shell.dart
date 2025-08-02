import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/shell_index_provider.dart';
import 'app_list.dart';
import 'create_app.dart';
import 'clarify_app.dart';
import 'deploy_app.dart';
import 'app_detail.dart';

class ShellPage extends ConsumerWidget {
  final List<String> menuLabels = [
    "App List",
    "Create App",
    "Clarify App",
    "Deploy",
    "Team",
  ];

  final List<IconData> menuIcons = [
    Icons.view_list,
    Icons.add,
    Icons.account_tree,
    Icons.rocket,
    Icons.people,
  ];

  final List<Widget> pages = [
    AppListPage(),
    CreateAppPage(),
    ClarifyAppPage(jsonData: {},),
    DeployAppPage(),
    Center(child: Text('Team Page', style: TextStyle(color: Colors.white, fontSize: 24))),
    AppDetailPage(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(shellIndexProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;

        return Scaffold(
          appBar: isMobile
              ? AppBar(
                  title: Text('Memexor OS'),
                  backgroundColor: const Color(0xFF161B22),
                  leading: Builder(
                    builder: (context) => IconButton(
                      icon: Icon(Icons.menu),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                )
              : null,
          drawer: isMobile ? _buildDrawer(ref, context, selectedIndex) : null,
          body: Row(
            children: [
              if (!isMobile) _buildSidebar(ref, selectedIndex),
              Expanded(
                child: Container(
                  color: Color(0xFF0D1117),
                  child: pages[selectedIndex],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSidebar(WidgetRef ref, int selectedIndex) {
    return Container(
      width: 240,
      color: Color(0xFF161B22),
      child: Column(
        children: [
          SizedBox(height: 40),
          Text("builder_shell", style: TextStyle(color: Colors.white, fontSize: 20)),
          SizedBox(height: 20),
          for (int i = 0; i < menuLabels.length; i++)
            _buildNavItem(ref, menuLabels[i], menuIcons[i], i, selectedIndex),
        ],
      ),
    );
  }

  Widget _buildDrawer(WidgetRef ref, BuildContext context, int selectedIndex) {
    return Drawer(
      child: Container(
        color: Color(0xFF161B22),
        child: ListView(
          children: [
            DrawerHeader(child: Text("Memexor OS", style: TextStyle(color: Colors.white))),
            for (int i = 0; i < menuLabels.length; i++)
              _buildNavItem(ref, menuLabels[i], menuIcons[i], i, selectedIndex, closeDrawer: () {
                Navigator.pop(context);
              }),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(WidgetRef ref, String label, IconData icon, int index, int selectedIndex, {VoidCallback? closeDrawer}) {
    final isSelected = index == selectedIndex;

    return Container(
      color: isSelected ? Colors.blueGrey[800] : Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(label, style: TextStyle(color: Colors.white)),
        onTap: () {
          ref.read(shellIndexProvider.notifier).state = index;
          if (closeDrawer != null) closeDrawer();
        },
      ),
    );
  }
}
