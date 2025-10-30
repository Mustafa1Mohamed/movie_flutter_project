import 'package:flutter/material.dart';

class MoviePopular extends StatelessWidget {
  const MoviePopular({
    super.key,
    required this.poster,
    required this.title,
    required this.overview,
    required this.width,
    required this.height,
    this.radious=20,
  });
  final String poster;
  final String title;
  final String overview;
  final double width;
  final double height;
  final double radious;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radious),
            image: DecorationImage(
              image: NetworkImage(poster),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title.length > 24 ? '$title...' : title,
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 23),
        ),
        Text(
          overview.length > 20 ? '${overview.substring(0, 20)}...' : overview,
          maxLines: 1,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 23,
            color: Color(0xff706E6E),
          ),
        ),
      ],
    );
  }
}
