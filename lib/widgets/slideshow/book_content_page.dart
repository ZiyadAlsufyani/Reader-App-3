import 'package:flutter/material.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/widgets/API/S3_service.dart';

class BookContentPage extends StatefulWidget {
  final Slide? slide;

  const BookContentPage({super.key, required this.slide});

  @override
  State<BookContentPage> createState() => _BookContentPageState();
}

class _BookContentPageState extends State<BookContentPage> {
  late final Future<Image> slideImage;

  @override
  void initState() {
    super.initState();
    slideImage = S3Service.downloadImage(widget.slide!.imageUrl);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(height: 10),
          Text(
            widget.slide!.text,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          SizedBox(
            child: slideImage != null
                ? FittedBox(
                    fit: BoxFit.fill,
                    clipBehavior: Clip.hardEdge,
                    child: FutureBuilder<Image>(
                      future: slideImage,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done &&
                            snapshot.hasData) {
                          return snapshot.data!;
                        } else if (snapshot.hasError) {
                          return const Text('Error loading image');
                        } else {
                          return const CircularProgressIndicator();
                        }
                      },
                    ),
                  )
                : const Text('لاتوجد صورة'),
          )
        ],
      ),
    );
  }
}
