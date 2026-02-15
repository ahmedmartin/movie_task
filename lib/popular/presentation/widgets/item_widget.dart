// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';

// class ItemWidget extends StatelessWidget {
//   final Movie movie;

//   const ItemWidget({super.key, required this.movie});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CachedNetworkImage(
//           imageUrl: '${dotenv.env['TMDB_IMAGE_BASE_URL']!}${movie.posterPath}',
//           fit: BoxFit.fill,
//           placeholder: (context, url) =>
//               const Center(child: CircularProgressIndicator()),
//           errorWidget: (context, url, error) => const Icon(Icons.broken_image),
//         ),
//         SizedBox(
//           width: 10,
//         ),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 movie.title,
//                 style:
//                     const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//               ),
//               Text(
//                 movie.overview,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),

//               ratingWidget(movie.voteAverage),
//             ],
//           ),
//         )
//       ],
//     );
//   }




// String get releaseYear {
//   if (releaseDate == null || releaseDate!.isEmpty) {
//     return 'N/A';
//   }
//   return releaseDate!.split('-').first;
// }

// }

import 'package:clean_architecture_posts_app/popular/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ItemWidget extends StatelessWidget {
  final Movie movie;

  const ItemWidget({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final imageBaseUrl = dotenv.env['TMDB_IMAGE_BASE_URL'] ?? '';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🎬 Poster
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.22,
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: '$imageBaseUrl${movie.posterPath}',
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.broken_image),
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // 📄 Info Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🎬 Title
                Text(
                  movie.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                // ⭐ Rating + 📅 Year
                Row(
                  children: [
                    ratingWidget(movie.voteAverage),
                    const SizedBox(width: 12),
                    const Icon(Icons.calendar_today,
                        size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      movie.releaseDate != null
                                ? movie.releaseDate!
                                    .split('-')
                                    .first
                                : '—',
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // 📄 Overview
                Text(
                  movie.overview?.isNotEmpty ==
                                true
                            ? movie.overview!
                            : 'No overview available for this movie.',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget ratingWidget(double? rating) {
  final formattedRating = (rating ?? 0).toStringAsFixed(1);

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.7),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 16),
        const SizedBox(width: 4),
        Text(
          formattedRating,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}
}
