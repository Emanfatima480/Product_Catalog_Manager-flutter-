// views/home/widgets/loading_state.dart

import 'package:flutter/material.dart';

class LoadingState extends StatelessWidget {
  const LoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Blue circle spinner matching Figma
          SizedBox(
            width: 64,
            height: 64,
            child: CircularProgressIndicator(
              strokeWidth: 6,
              color: const Color(0xFF1B3A8A),
              backgroundColor: const Color(0xFF1B3A8A).withOpacity(0.15),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Loading products...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B3A8A),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Synchronizing architectural datasets',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF888888),
            ),
          ),
        ],
      ),
    );
  }
}