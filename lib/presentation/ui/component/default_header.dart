import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DefaultHeader extends StatelessWidget {
  const DefaultHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: (){
            context.pop();
          },
          child: const Icon(
            Icons.arrow_back,
            size: 24.0,
          ),
        ),
        const SizedBox(height: 20.0),
        const Divider(
          height: 0,
          thickness: 1.0,
          color: Colors.black,
        ),
      ],
    );
  }
}
