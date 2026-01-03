import 'package:flutter/material.dart';

class SavedView extends StatelessWidget {
  const SavedView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Saved results will appear here ⭐',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
