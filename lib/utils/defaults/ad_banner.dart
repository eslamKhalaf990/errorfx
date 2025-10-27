import 'package:errorfx/utils/defaults/default_text.dart';
import 'package:flutter/material.dart';

class AdBanner extends StatelessWidget {
  final String imageUrl;
  final VoidCallback onSkip;

  const AdBanner({
    super.key,
    required this.imageUrl,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Banner image
          Positioned.fill(
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
            ),
          ),

          // Skip button
          Positioned(
            top: 15,
            right: 15,
            child: GestureDetector(
                onTap: onSkip,
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Theme.of(context).colorScheme.tertiary.withAlpha(50),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                    child: DefaultText(txt: "Skip", color: Colors.white.withAlpha(200),),
                ),
            ),
          ),
        ],
      ),
    );
  }
}
