import 'package:flutter/material.dart';

void main() => runApp(MyContactsApp());

class MyContactsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyContacts());
  }
}

class MyContacts extends StatefulWidget {
  @override
  // ignore: library_private_types_in_public_api
  _MyContactsState createState() => _MyContactsState();
}

class _MyContactsState extends State<MyContacts> {
  // Simplified list of contacts
  List<Map<String, String>> contacts = [
    {'name': 'Ahmed', 'number': '03004567890'},
    {'name': 'Sarah', 'number': '03123456789'},
    {'name': 'Ali', 'number': '03234567890'},
    {'name': 'Fatima', 'number': '03345678901'},
    {'name': 'John', 'number': '03456789012'},
  ];

  final nameCtrl = TextEditingController();
  final numCtrl = TextEditingController();

  void addContact() => showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text("Add New Contact"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameCtrl,
            decoration: InputDecoration(hintText: "Enter Name"),
          ),
          TextField(
            controller: numCtrl,
            decoration: InputDecoration(hintText: "Enter Phone Number"),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            nameCtrl.clear();
            numCtrl.clear();
            Navigator.pop(context);
          },
          child: Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              contacts.add({'name': nameCtrl.text, 'number': numCtrl.text});
            });
            nameCtrl.clear();
            numCtrl.clear();
            Navigator.pop(context);
          },
          child: Text("Add Contact"),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("My Contacts")),
    body: ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return ListTile(
          leading: CircleAvatar(child: Text(contact['name']![0])),
          title: Text(contact['name']!),
          subtitle: Text(contact['number']!),
          trailing: Icon(Icons.call),
        );
      },
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: addContact,
      child: Icon(Icons.add),
    ),
  );
}
