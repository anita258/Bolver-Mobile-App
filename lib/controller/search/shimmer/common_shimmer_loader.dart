import 'package:flutter/material.dart';

class CommonShimmerLoader extends StatelessWidget {
  final int itemCount;

  const CommonShimmerLoader({super.key, this.itemCount = 3});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount, // Shimmer ke liye dummy items
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 25),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Container(
                  height: 16,
                  color: Colors.grey.shade300,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
