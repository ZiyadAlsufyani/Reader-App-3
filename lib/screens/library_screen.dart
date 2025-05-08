import 'package:flutter/material.dart';
import 'package:reader_app/widgets/common/bottom_app_bar.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:file_picker/file_picker.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  List<Map<String, String>> filteredBooks = [];

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  // Future<void> uploadImage() async {
  //   // Select a file from the device
  //   final result = await FilePicker.platform.pickFiles(
  //     type: FileType.custom,
  //     withData: false,
  //     // Ensure to get file stream for better performance
  //     withReadStream: true,
  //     allowedExtensions: ['jpg', 'png', 'gif'],
  //   );

  //   if (result == null) {
  //     safePrint('No file selected');
  //     return;
  //   }

  //   // Upload file using the filename
  //   final platformFile = result.files.single;
  //   try {
  //     final result = await Amplify.Storage.uploadFile(
  //       localFile: AWSFile.fromStream(
  //         platformFile.readStream!,
  //         size: platformFile.size,
  //       ),
  //       path: StoragePath.fromString('public/${platformFile.name}'),
  //       onProgress: (progress) {
  //         safePrint('Fraction completed: ${progress.fractionCompleted}');
  //       },
  //     ).result;
  //     safePrint('Successfully uploaded file: ${result.uploadedItem.path}');
  //   } on StorageException catch (e) {
  //     safePrint(e.message);
  //   }
  // }

  // Simulate loading
  Future<void> _loadBooks() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(28),
                        bottomRight: Radius.circular(28)),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(50, 0, 0, 0),
                        blurRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.only(bottom: 24, right: 16),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          margin: const EdgeInsets.only(
                              top: 24, bottom: 24, right: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 16, top: 32),
                                child: Text(
                                  'المكتبة',
                                  style:
                                      Theme.of(context).textTheme.headlineLarge,
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.only(right: 16, top: 8),
                                child: Text(
                                  'إبحث في محفوظات مكتبتك',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Search Bar
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: TextField(
                          controller: _searchController,
                          // onChanged: (value) => ,
                          decoration: InputDecoration(
                            hintText: 'ابحث عن كتاب...',
                            prefixIcon: const Icon(Icons.search),
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )),
              // Header

              const SizedBox(height: 16),

              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 50),
                  child: CircularProgressIndicator(),
                )
              else if (filteredBooks.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50),
                  child: Text(
                    'لا توجد نتائج للبحث',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )
              // else
              //   _bookSection('النتائج', filteredBooks),

              // ElevatedButton(
              //     onPressed: () => uploadImage(),
              //     child: const Text('إضافة صورة جديد'))
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomAppBar(selectedIndex: 1),
    );
  }

// We will import the same book widget from the main screen to avoid code duplication

  // Widget _bookSection(String title, List<Map<String, String>> books) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Container(
  //           margin: const EdgeInsets.only(right: 16),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Text(
  //                 title,
  //                 style: Theme.of(context).textTheme.bodyMedium,
  //               ),
  //               TextButton(
  //                 onPressed: () {
  //                   // TODO: make the books deletable from the user's library
  //                 },
  //                 child: Text(
  //                   'تعديل >',
  //                   style: Theme.of(context).textTheme.bodySmall,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //         const SizedBox(height: 8),
  //         GridView.builder(
  //           physics: const NeverScrollableScrollPhysics(),
  //           shrinkWrap: true,
  //           itemCount: books.length,
  //           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //             crossAxisCount: 3,
  //             mainAxisSpacing: 12,
  //             crossAxisSpacing: 12,
  //             childAspectRatio: 0.6,
  //           ),
  //           itemBuilder: (context, index) {
  //             final book = books[index];
  //             return Container(
  //               decoration: BoxDecoration(
  //                 color: Constants.bookBackgroundColor,
  //                 borderRadius: BorderRadius.circular(10),
  //               ),
  //               child: Column(
  //                 children: [
  //                   Expanded(
  //                     flex: 2,
  //                     child: Container(
  //                       margin: const EdgeInsets.all(8),
  //                       decoration: BoxDecoration(
  //                         color: Colors.grey.shade300,
  //                         borderRadius: BorderRadius.circular(8),
  //                       ),
  //                       child: const Icon(Icons.book,
  //                           size: 40, color: Colors.black54),
  //                     ),
  //                   ),
  //                   Padding(
  //                     padding: const EdgeInsets.symmetric(horizontal: 6),
  //                     child: Text(
  //                       book['title'] ?? '',
  //                       textAlign: TextAlign.center,
  //                       maxLines: 2,
  //                       overflow: TextOverflow.ellipsis,
  //                       style: TextStyle(
  //                         fontSize: 14,
  //                         fontWeight: FontWeight.bold,
  //                         color: Constants.mainTextColor,
  //                       ),
  //                     ),
  //                   ),
  //                   Padding(
  //                     padding: const EdgeInsets.symmetric(
  //                         horizontal: 6, vertical: 4),
  //                     child: Text(
  //                       book['author'] ?? '',
  //                       textAlign: TextAlign.center,
  //                       maxLines: 1,
  //                       overflow: TextOverflow.ellipsis,
  //                       style: TextStyle(
  //                         fontSize: 12,
  //                         color: Constants.subtitleTextColor,
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             );
  //           },
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
