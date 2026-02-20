import 'package:flutter/material.dart';

class SearchEmpty extends StatelessWidget {
  const SearchEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          Icon(Icons.question_mark, color: Colors.grey, size: 64),
          Text(
            "Tidak Ada data",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Text(
            "Tidak Ada Restoran yang cocok dengan pencarian Anda.",
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
