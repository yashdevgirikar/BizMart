import 'package:flutter/material.dart';

class RatingWidget extends StatelessWidget {
  final double starCount;
  const RatingWidget({
    super.key,
    required this.starCount,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            (starCount >= 1) ? Icons.star : Icons.star_border_outlined,
            size: 10,
          ),
          Icon(
            (starCount >= 2) ? Icons.star : Icons.star_border_outlined,
            size: 10,
          ),
          Icon(
            (starCount >= 3) ? Icons.star : Icons.star_border_outlined,
            size: 10,
          ),
          Icon(
            (starCount >= 4) ? Icons.star : Icons.star_border_outlined,
            size: 10,
          ),
          Icon(
            (starCount >= 5) ? Icons.star : Icons.star_border_outlined,
            size: 10,
          ),
        ],
      ),
    );
  }
}
