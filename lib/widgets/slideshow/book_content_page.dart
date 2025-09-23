// import 'package:flutter/material.dart';
// import 'package:reader_app/models/Slide.dart';
// import 'package:reader_app/Network/API/s3_service.dart';

// class BookContentPage extends StatefulWidget {
//   final Slide? slide;

//   const BookContentPage({super.key, required this.slide});

//   @override
//   State<BookContentPage> createState() => _BookContentPageState();
// }

// class _BookContentPageState extends State<BookContentPage> {
//   late final Future<Widget> slideMedia;

//   @override
//   void initState() {
//     super.initState();
//     slideMedia = S3Service.downloadMedia(widget.slide!.imageUrl);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           const SizedBox(height: 10),
//           Text(
//             widget.slide!.text,
//             style: Theme.of(context).textTheme.bodyMedium,
//           ),
//           const SizedBox(height: 20),
//           // Replace your SizedBox/FittedBox combination with this:
//           Container(
//             constraints: const BoxConstraints(
//               // Limit maximum height
//               maxHeight: 400,
//             ),
//             width: double.infinity,
//             child:
//                 // Note: incase of unexpected behavior, consider uncommenting the below line
//                 // slideMedia != null ?
//                 FutureBuilder<Widget>(
//               future: slideMedia,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.done &&
//                     snapshot.hasData) {
//                   return snapshot.data!;
//                 } else if (snapshot.hasError) {
//                   return const Text('Error loading media');
//                 } else {
//                   return const Center(child: CircularProgressIndicator());
//                 }
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:reader_app/Network/cache/Slidshow_Cashing.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/widgets/common/Image_dealer.dart';

class BookContentPage extends StatelessWidget {
  final Slide slide;
  final SlideshowCaching cache; // pass from the parent (ReaderPage)

  const BookContentPage({
    super.key,
    required this.slide,
    required this.cache,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page text (from database, not S3)
          Text(
            slide.text,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),

          // Page image (medium-first -> full on linger/zoom)
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 400),
            child: ImageDealer(
              imageUrl: slide.imageUrl,
              cache: cache,
            ),
          ),
        ],
      ),
    );
  }
}
