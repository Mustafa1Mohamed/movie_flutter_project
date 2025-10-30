import 'package:flutter/material.dart';

class DisplayUpComing extends StatelessWidget {
  const DisplayUpComing({
    super.key,
    required this.poster,
    required this.title,
    required this.overview,
  });
  final String poster;
  final String title;
  final String overview;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 139,
          height: 138,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://image.tmdb.org/t/p/w500$poster'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title.length > 14 ? '${title.substring(0, 14)}...' : title,
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
        Text(
          overview.length > 14 ? '${overview.substring(0, 14)}...' : overview,
          maxLines: 1,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: Color(0xff706E6E),
          ),
        ),
      ],
    );
  }
}
