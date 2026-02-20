import 'package:flutter/material.dart';

class DetailError extends StatelessWidget {
  final String message;

  const DetailError({super.key, required this.message});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              Icon(Icons.warning, color: Colors.red, size: 64),
              Text(
                "Gagal Memuat Data",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text(message),
            ],
          ),
        ),
      ),
    );
  }
}
