import 'package:flutter/material.dart';

class DisplayPage extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String age;
  final String phone;
  final String address;

  const DisplayPage({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.phone,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Submitted Information"),
        backgroundColor: Colors.grey,
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                spreadRadius: 1,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Table(
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(3),
            },
            border: TableBorder.all(color: Colors.grey, width: 1),
            children: [
              _buildRow("First Name", firstName),
              _buildRow("Last Name", lastName),
              _buildRow("Age", age),
              _buildRow("Phone", phone),
              _buildRow("Address", address),
            ],
          ),
        ),
      ),
    );
  }

  TableRow _buildRow(String field, String value) {
    return TableRow(
      children: [
        Container(
          color: Colors.grey.shade200,
          padding: const EdgeInsets.all(12),
          child: Text(
            field,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            value,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
}
