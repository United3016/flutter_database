import 'package:flutter/material.dart';
import 'database_helper.dart';

// Here we are using a global variable, using the Singleton pattern
final dbHelper = DatabaseHelper.instance;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // initialize the database
  await dbHelper.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SQFlite Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  // homepage layout
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('sqflite CRUD Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: _insert,
              child: const Text('insert'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _query,
              child: const Text('query all'),
            ),
            const SizedBox(height: 10),
            // NEW button for Part 2
            ElevatedButton(
              onPressed: _queryById,
              child: const Text('query by ID (1)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _update,
              child: const Text('update (ID 1)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _delete,
              child: const Text('delete last row'),
            ),
            const SizedBox(height: 10),
            // NEW button for Part 2
            ElevatedButton(
              onPressed: _deleteAll,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('DELETE ALL'),
            ),
          ],
        ),
      ),
    );
  }

  // Button onPressed methods

  void _insert() async {
    // row to insert
    Map<String, dynamic> row = {
      DatabaseHelper.columnName: 'Bob',
      DatabaseHelper.columnAge: 23
    };
    final id = await dbHelper.insert(row);
    debugPrint('inserted row id: $id');
  }

  void _query() async {
    final allRows = await dbHelper.queryAllRows();
    debugPrint('query all rows:');
    for (final row in allRows) {
      debugPrint(row.toString());
    }
  }

  // NEW method for Part 2: Query by ID
  void _queryById() async {
    // We'll hardcode ID 1 for this example
    const idToQuery = 1; 
    final row = await dbHelper.queryById(idToQuery);

    debugPrint('query row by id $idToQuery:');
    if (row != null) {
      debugPrint(row.toString());
    } else {
      debugPrint('Row with id $idToQuery not found.');
    }
  }

  void _update() async {
    // row to update (ID 1)
    Map<String, dynamic> row = {
      DatabaseHelper.columnId: 1,
      DatabaseHelper.columnName: 'Mary',
      DatabaseHelper.columnAge: 32
    };
    final rowsAffected = await dbHelper.update(row);
    debugPrint('updated $rowsAffected row(s)');
  }

  void _delete() async {
    // Assuming that the number of rows is the id for the last row.
    final id = await dbHelper.queryRowCount();
    final rowsDeleted = await dbHelper.delete(id);
    debugPrint('deleted $rowsDeleted row(s): row $id');
  }

  // NEW method for Part 2: Delete All
  void _deleteAll() async {
    final rowsDeleted = await dbHelper.deleteAllRows();
    debugPrint('deleted $rowsDeleted row(s). Database is now empty.');
  }
}