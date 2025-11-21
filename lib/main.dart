import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Sample data
List<String> items = ['Item 1', 'Item 2', 'Item 3'];

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('CRUD')),
        body: ItemList(),
      ),
    );
  }
}

class ItemList extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  void addItem(String item) {
    items.add(item);
  }

  void deleteItem(int index) {
    items.removeAt(index);
  }

  void updateItem(int index, String newItem) {
    items[index] = newItem;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(controller: controller),
              ),
              ElevatedButton(
                  onPressed: () {
                    addItem(controller.text);
                    controller.clear();
                  },
                  child: Text('Add'))
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(items[index]),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          updateItem(index, 'Updated Item ${index + 1}');
                        }),
                    IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          deleteItem(index);
                        }),
                  ],
                ),
              );
            },
          ),
        )
      ],
    );
  }
}
