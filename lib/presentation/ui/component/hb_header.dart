import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HbHeader extends StatelessWidget {
  final String? title;

  const HbHeader({
    this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 20.0, bottom: 20.0),
      child: SizedBox(
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => context.pop(),
              child: const Icon(Icons.arrow_back_ios_new_rounded, size: 24.0, color: Colors.black),
            ),
            if(title!=null)
              Text(title!, style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.w600)),
            const SizedBox(width: 24.0, height: 24.0),
          ],
        ),
      ),
    );
  }
}
