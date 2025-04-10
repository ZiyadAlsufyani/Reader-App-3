import 'package:flutter/material.dart';

class BookGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      childAspectRatio: 0.75,
      children: List.generate(6, (index) {
        return Card(
          child: Column(
            children: [
              Expanded(
                child: Image.asset('assets/book_cover$index.png',
                    fit: BoxFit.cover),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Book Title $index'),
              ),
            ],
          ),
        );
      }),
    );
  }
}
