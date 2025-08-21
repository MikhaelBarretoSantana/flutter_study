import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:time_tracker/build/build_all_entries.dart";
import "package:time_tracker/build/build_entry_by_project.dart";
import '../models/time_entry.dart';
import "../providers/time_entry_provider.dart";
import "../screens/add_time_entry_screen.dart";

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Time Tracking")),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white,
          tabs: [
            Tab(text: "All Entries"),
            Tab(text: "Grouped by Projects"),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.green[900]),
              child: Center(
                child: Text(
                  "Menu",
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.folder, color: Colors.greenAccent[700]),
              title: Text("Projects"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "/project_management");
              },
            ),
            ListTile(
              leading: Icon(Icons.task, color: Colors.greenAccent[700]),
              title: Text("Tasks"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, "/task_management");
              },
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          BuildAllEntries(buildContext: context),
          BuildEntryByProject(buildContext: context),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green[300],
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AddTimeEntryScreen()),
        ),
        tooltip: "Add Time Entry",
        child: Icon(Icons.add),
      ),
    );
  }
}
