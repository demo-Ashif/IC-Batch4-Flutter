import 'package:flutter/material.dart';

class ListGridExample extends StatelessWidget {
  const ListGridExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.9
          ),
          itemCount: 100,
          itemBuilder: (context, index) {
            return Container(color: Colors.amber,
            child: Center(
              child: Text('Item No #${index+1}'),
            ),);
          },
        ),
      ),
    );
  }
}
