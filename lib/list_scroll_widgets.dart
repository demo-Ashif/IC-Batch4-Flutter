import 'package:flutter/material.dart';

class ListScrollWidgets extends StatelessWidget {
  const ListScrollWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView.builder(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
          itemCount: 50,
          itemBuilder: (context, index) {
            // if (index < 5) return SizedBox();
            return Card(
              child: ListTile(
                leading: Icon(Icons.add),
                title: Text('Title Index #${index + 1}'),
                subtitle: Text('Subtitle Name'),
                trailing: Icon(Icons.abc_outlined),
              ),
            );
          },
        ),
      ),
    );
  }
}
