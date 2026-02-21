import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/provider/review_add_provider.dart';
import 'package:dcd_restaurant_app/static/review_add_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReviewAddScreen extends StatefulWidget {
  final Restaurant rest;
  const ReviewAddScreen({super.key, required this.rest});

  @override
  State<ReviewAddScreen> createState() => _ReviewAddScreenState();
}

class _ReviewAddScreenState extends State<ReviewAddScreen> {
  final nameController = TextEditingController();
  final reviewController = TextEditingController();
  @override
  void initState() {
    super.initState();
    context.read<ReviewAddProvider>().reset();
  }

  @override
  void dispose() {
    nameController.dispose();
    reviewController.dispose();
    super.dispose();
  }

  void submitReview() {
    final name = nameController.text;
    final review = reviewController.text;
    final id = widget.rest.id;
    context.read<ReviewAddProvider>().addReview(id, name, review);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ReviewAddProvider>().resultState;
    if (state is ReviewAddSuccessState) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.pop(context, true);
        }
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Add Review", style: Theme.of(context).textTheme.labelSmall),
            Text(widget.rest.name),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key("ReviewerNameInput"),
            controller: nameController,
            decoration: const InputDecoration(
              labelText: "Your Name",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            key: const Key("ReviewInput"),
            controller: reviewController,
            decoration: const InputDecoration(
              labelText: "Review",
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          Consumer<ReviewAddProvider>(
            builder: (context, provider, child) {
              return ElevatedButton(
                onPressed: provider.resultState is ReviewAddLoadingState
                    ? null
                    : submitReview,
                child: provider.resultState is ReviewAddLoadingState
                    ? const CircularProgressIndicator()
                    : const Text("Submit"),
              );
            },
          ),
          const SizedBox(height: 16),
          if (state is ReviewAddErrorState)
            Text(state.message, style: const TextStyle(color: Colors.red)),
        ],
      ),
    );
  }
}
