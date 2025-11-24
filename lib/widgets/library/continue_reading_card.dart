// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:reader_app/models/Read.dart';
// import 'package:reader_app/models/UserBookProgress.dart';
// import 'package:reader_app/models/Slide.dart';
// import 'package:reader_app/providers/user_provider.dart';
// import 'package:reader_app/Network/API/api_service.dart';
// import 'package:reader_app/Network/API/S3_service.dart'; // For images
// import 'package:reader_app/screens/book_content_screen.dart';

// class LibraryContinueReadingCard extends StatefulWidget {
//   const LibraryContinueReadingCard({super.key});

//   @override
//   State<LibraryContinueReadingCard> createState() =>
//       _LibraryContinueReadingCardState();
// }

// class _LibraryContinueReadingCardState
//     extends State<LibraryContinueReadingCard> {
//   Read? _lastRead;
//   UserBookProgress? _progress;
//   ImageProvider? _imageProvider;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _loadData();
//   }

//   Future<void> _loadData() async {
//     final user = Provider.of<UserProvider>(context, listen: false).user;
//     if (user == null) {
//       setState(() => _isLoading = false);
//       return;
//     }

//     final progress = await ApiService.getLastReadProgress(user.id);
//     if (progress == null) {
//       setState(() => _isLoading = false);
//       return;
//     }

//     final read = await ApiService.getReadById(progress.bookId);
//     final slides = await ApiService.listSlidesByRead(progress.bookId);

//     ImageProvider? image;
//     if (read != null) {
//       image = await S3Service().imageProvider(read.thumbnailUrl);
//     }

//     if (mounted) {
//       setState(() {
//         _progress = progress;
//         _lastRead = read?.copyWith(slides: slides.whereType<Slide>().toList());
//         _imageProvider = image;
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }
//     if (_lastRead == null || _progress == null) {
//       return Card(
//           child: ListTile(
//         title: Text("لم تبدأ بالقراءة بعد",
//             style: Theme.of(context).textTheme.bodyMedium),
//       ));
//     }

//     final totalPages = _lastRead!.slides?.length ?? 1;
//     final currentPage = _progress!.lastSlideNumber;
//     final percentage = totalPages > 0 ? (currentPage + 1) / totalPages : 0.0;

//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   width: 90,
//                   height: 140,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(8),
//                     image: _imageProvider != null
//                         ? DecorationImage(
//                             image: _imageProvider!, fit: BoxFit.cover)
//                         : null,
//                     color: Colors.grey.shade200,
//                   ),
//                   child: _imageProvider == null ? const Icon(Icons.book) : null,
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         _lastRead!.title,
//                         style: Theme.of(context).textTheme.titleLarge,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'من ${_lastRead!.authorName}',
//                         style: Theme.of(context).textTheme.bodySmall,
//                       ),
//                       const SizedBox(height: 24),
//                       Text(
//                         'مكتمل ${(percentage * 100).toStringAsFixed(0)}%',
//                         style: Theme.of(context).textTheme.bodySmall,
//                       ),
//                       const SizedBox(height: 4),
//                       LinearProgressIndicator(value: percentage),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () {
//                   if (_lastRead != null && _progress != null) {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => BookContentScreen(
//                           readSlides: _lastRead!.slides ?? [],
//                           readTitle: _lastRead!.title,
//                           bookId: _lastRead!.id,
//                         ),
//                       ),
//                     );
//                   }
//                 },
//                 child: const Text('أكمل القراءة'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );

//     // return Card(
//     //   child: Column(
//     //     children: [
//     //       Row(
//     //         crossAxisAlignment: CrossAxisAlignment.start,
//     //         children: [
//     //           Expanded(
//     //             flex: 3,
//     //             child: Column(
//     //               crossAxisAlignment: CrossAxisAlignment.start,
//     //               children: [
//     //                 Text('complete ${(percentage * 100).toStringAsFixed(0)}%'),
//     //                 const SizedBox(height: 8),
//     //                 Text(_lastRead!.title,
//     //                     style: Theme.of(context).textTheme.titleLarge),
//     //                 Text('by ${_lastRead!.authorName}',
//     //                     style: Theme.of(context).textTheme.bodySmall),
//     //                 const SizedBox(height: 12),
//     //                 LinearProgressIndicator(value: percentage),
//     //               ],
//     //             ),
//     //           ),
//     //           const SizedBox(width: 16),
//     //           Expanded(
//     //             flex: 2,
//     //             child: Container(
//     //               height: 120,
//     //               decoration: BoxDecoration(
//     //                 borderRadius: BorderRadius.circular(8),
//     //                 image: _imageProvider != null
//     //                     ? DecorationImage(
//     //                         image: _imageProvider!, fit: BoxFit.cover)
//     //                     : null,
//     //                 color: Colors.grey.shade200,
//     //               ),
//     //               child: _imageProvider == null ? const Icon(Icons.book) : null,
//     //             ),
//     //           ),
//     //         ],
//     //       ),
//     //       const SizedBox(height: 16),
//     //       SizedBox(
//     //         width: double.infinity,
//     //         child: ElevatedButton(
//     //           onPressed: () {
//     //             if (_lastRead != null && _progress != null) {
//     //               Navigator.push(
//     //                 context,
//     //                 MaterialPageRoute(
//     //                   builder: (context) => BookContentScreen(
//     //                     readSlides: _lastRead!.slides ?? [],
//     //                     readTitle: _lastRead!.title,
//     //                     bookId: _lastRead!.id,
//     //                   ),
//     //                 ),
//     //               );
//     //             }
//     //           },
//     //           child: const Text('أكمل القراءة'),
//     //         ),
//     //       ),
//     //     ],
//     //   ),
//     // );
//   }
// }
