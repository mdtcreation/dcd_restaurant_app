import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class DetailLoading extends StatelessWidget {
  const DetailLoading({super.key});
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 8,
        children: [
          BoxPlaceholder(height: 200),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 8,
              children: [
                BoxPlaceholder(height: 32),
                BoxPlaceholder(height: 18),
                BoxPlaceholder(height: 120),
                BoxPlaceholder(height: 32),
                BoxPlaceholder(height: 32),
                BoxPlaceholder(height: 120),
                BoxPlaceholder(height: 32),
                BoxPlaceholder(height: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BoxPlaceholder extends StatelessWidget {
  final double? height;
  const BoxPlaceholder({super.key, this.height});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[500]!,
      highlightColor: Colors.grey[300]!,
      child: SizedBox(
        child: Container(
          height: height ?? 75.0,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(3.0),
          ),
        ),
      ),
    );
  }
}
