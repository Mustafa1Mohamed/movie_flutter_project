import 'package:flutter/material.dart';

class DisplayingTopRated extends StatelessWidget {
  const DisplayingTopRated({
    super.key,
    required this.length,
    required this.poster,
    required this.title,
    required this.overview,
  });
  final int length;
  final String poster;
  final String title;
  final String overview;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      separatorBuilder: (context, index) => const SizedBox(width: 20),
      itemCount: length,
      itemBuilder: (context, index) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 139,
            height: 138,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(poster),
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
      ),
    );
  }
}
