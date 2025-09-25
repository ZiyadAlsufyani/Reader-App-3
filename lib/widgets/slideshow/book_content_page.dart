import 'package:flutter/material.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/Network/API/s3_service.dart';

class BookContentPage extends StatefulWidget {
  final Slide? slide;

  const BookContentPage({super.key, required this.slide});

  @override
  State<BookContentPage> createState() => _BookContentPageState();
}

class _BookContentPageState extends State<BookContentPage>
    with AutomaticKeepAliveClientMixin<BookContentPage> {
  late final Future<Widget> slideMedia;

  @override
  bool get wantKeepAlive => true; // keep this page alive when swiped away

  @override
  void initState() {
    super.initState();
    final url = widget.slide?.imageUrl ?? '';
    slideMedia = url.isEmpty
        ? Future.value(const SizedBox())
        : S3Service.downloadMedia(url); // your existing API that returns Widget
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // required with keep-alive mixin

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(height: 10),
          Text(
            widget.slide?.text ?? '',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Container(
            constraints: const BoxConstraints(maxHeight: 400),
            width: double.infinity,
            child: FutureBuilder<Widget>(
              future: slideMedia,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done &&
                    snapshot.hasData) {
                  return snapshot.data!;
                } else if (snapshot.hasError) {
                  return const Text('Error loading media');
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
