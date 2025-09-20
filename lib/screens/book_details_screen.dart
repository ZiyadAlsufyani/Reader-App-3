import 'package:flutter/material.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/models/Slide.dart';
import 'package:reader_app/screens/book_content_screen.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/widgets/slideshow/book_cover_header.dart';
import 'package:reader_app/widgets/slideshow/book_info_card.dart';

class BookDetailsScreen extends StatefulWidget {
  final Read read;

  const BookDetailsScreen({super.key, required this.read});

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  late List<Slide?> readSlides;
  bool _isLoading = false;

  void _getSlides() async {
    setState(() {
      _isLoading = true;
    });

    try {
      readSlides = (await ApiService.listSlidesByRead(widget.read.id))
          .whereType<Slide>()
          .toList();

      setState(() {
        _isLoading = false;
      });
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BookContentScreen(
            readSlides: readSlides,
            readTitle: widget.read.title,
          ),
        ),
      );
    } catch (error) {
      setState(() {
        _isLoading = false;
      });

      // Handle errors (e.g., show a snackbar or dialog)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load slides: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  // show the cover header with image, title, author
                  BookCoverHeader(
                    author: widget.read.authorName,
                    title: widget.read.title,
                    imageUrl: widget.read.thumbnailUrl,
                  ),
                  const SizedBox(height: 24),
                  // Show description
                  BookDescriptionCard(description: widget.read.description),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            // Show read button
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  _getSlides();
                },
                child: _isLoading
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                            CircularProgressIndicator(),
                            SizedBox(width: 12),
                            Text('جاري تجهيز الكتاب...')
                          ])
                    : Text(
                        'إقرأ الآن',
                      ),
              ),
              // child: ReadButton(
              //   readId: widget.read.id,
              //   readTitle: widget.read.title,
              // ),
            ),
          ],
        ),
      ),
    );
  }
}
