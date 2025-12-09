import 'package:flutter/material.dart';
import 'package:reader_app/Network/cache/cached_read.dart';
import 'package:reader_app/Network/cache/read_repository.dart';
import 'package:reader_app/models/Read.dart';
import 'package:reader_app/models/BookCategory.dart';
import 'package:reader_app/widgets/common/book_card.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/widgets/mainwidget/book_section.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController searchController = TextEditingController();
  bool isSearchExpanded = false;
  bool isSearching = false;

  final ReadRepository repository = ReadRepository();
  String selectedCategory = "";

  Future<List<CachedRead>>? categoryFuture;
  Future<List<Read>>? searchFuture;

  // Default book sections
  late final Future<List<CachedRead>> personalGrowth;
  late final Future<List<CachedRead>> fiction;
  late final Future<List<CachedRead>> art;
  late final Future<List<CachedRead>> biography;
  late final Future<List<CachedRead>> science;
  late final Future<List<CachedRead>> technology;
  late final Future<List<CachedRead>> business;
  late final Future<List<CachedRead>> other;
  late final Future<List<CachedRead>> education;
  late final Future<List<CachedRead>> history;

  @override
  void initState() {
    super.initState();

    // Load all categories for default mode
    fiction = repository.getReadsByCategory("FICTION");
    art = repository.getReadsByCategory("ART");
    biography = repository.getReadsByCategory("BIOGRAPHY");
    education = repository.getReadsByCategory("EDUCATION");
    science = repository.getReadsByCategory("SCIENCE");
    personalGrowth = repository.getReadsByCategory("PERSONAL_GROWTH");
    technology = repository.getReadsByCategory("TECHNOLOGY");
    business = repository.getReadsByCategory("BUSINESS");
    other = repository.getReadsByCategory("OTHER");
    history = repository.getReadsByCategory("HISTORY");
  }

  // ------------------------------------------------
  //  CATEGORY SELECTION
  // ------------------------------------------------
  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
      isSearching = false;

      categoryFuture = repository.getReadsByCategory(category);
    });
  }

  // ------------------------------------------------
  //  SEARCH TRIGGER
  // ------------------------------------------------
  void triggerSearch(String query) {
    if (query.trim().isEmpty) {
      setState(() => isSearching = false);
      return;
    }

    setState(() {
      isSearching = true;
      selectedCategory = "";

      // searchFuture = ApiService.searchReads(query); // TODO replace with correct name
    });
  }

  // ------------------------------------------------
  //  UI BUILD
  // ------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 8),

            //------------------------------------------------------------------
            // SEARCH BAR AREA (BIGGER BUTTON)
            //------------------------------------------------------------------
            Padding(
              padding: const EdgeInsets.all(16),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: isSearchExpanded
                    ? MediaQuery.of(context).size.width * 0.92
                    : 60,
                height: 48,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      iconSize: 28,
                      icon: const Icon(Icons.search),
                      onPressed: () {
                        setState(() {
                          isSearchExpanded = !isSearchExpanded;
                        });
                      },
                    ),

                    // expanded search field
                    if (isSearchExpanded)
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          textAlign: TextAlign.right,
                          decoration: const InputDecoration(
                            hintText: "ابحث عن كتاب...",
                            border: InputBorder.none,
                          ),
                          onChanged: (value) => triggerSearch(value),
                        ),
                      ),

                    // Clear button
                    if (isSearchExpanded && searchController.text.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          searchController.clear();
                          triggerSearch("");
                        },
                      ),
                  ],
                ),
              ),
            ),

            //------------------------------------------------------------------
            // CATEGORY BUTTON ROW
            //------------------------------------------------------------------
            SizedBox(
              height: 65,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(8),
                children: [
                  _categoryButton("PERSONAL_GROWTH", "تطوير الذات"),
                  _categoryButton("HISTORY", "تاريخ"),
                  _categoryButton("TECHNOLOGY", "تقنية"),
                  _categoryButton("BIOGRAPHY", "سيرة"),
                  _categoryButton("SCIENCE", "علوم"),
                  _categoryButton("EDUCATION", "تعليم"),
                  _categoryButton("FICTION", "خيال"),
                  _categoryButton("ART", "فن"),
                  _categoryButton("BUSINESS", "أعمال"),
                  _categoryButton("OTHER", "أخرى"),
                ],
              ),
            ),

            const SizedBox(height: 12),

            //------------------------------------------------------------------
            // RESULT AREA (DEFAULT / SEARCH / CATEGORY)
            //------------------------------------------------------------------
            if (isSearching)
              _buildSearchResults(searchFuture)
            else if (selectedCategory.isNotEmpty)
              _buildBookSectionResults(categoryFuture)
            else
              _buildDefaultSections(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------
  // CATEGORY BUTTON BUILDER
  // ------------------------------------------------
  Widget _categoryButton(String key, String label) {
    return GestureDetector(
      onTap: () {
        if (selectedCategory == key) {
          // User tapped the same category → deselect
          setState(() {
            selectedCategory = "";
            categoryFuture = null;
          });
        } else {
          selectCategory(key);
        }
      },
      child: Card(
        elevation: selectedCategory == key ? 1 : 4,
        margin: const EdgeInsets.symmetric(horizontal: 5),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: selectedCategory == key
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).cardColor,
            ),
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------
  // RESULT FOR CATEGORY
  // ------------------------------------------------
  Widget _buildCategoryResults(Future<List<Read?>>? future) {
    if (future == null) return const SizedBox();

    return FutureBuilder<List<Read?>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
              child: Padding(
            padding: EdgeInsets.all(20),
            child: CircularProgressIndicator(),
          ));
        }

        final data = snapshot.data ?? [];
        if (data.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text("لا توجد كتب في هذه الفئة"),
          );
        }

        return _gridOfBooks(data.whereType<Read>().toList());
      },
    );
  }

  Widget _buildBookSectionResults(Future<List<CachedRead>>? future) {
    if (future == null) return const SizedBox();

    return FutureBuilder<List<CachedRead>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
              child: Padding(
            padding: EdgeInsets.all(20),
            child: CircularProgressIndicator(),
          ));
        }

        final data = snapshot.data ?? [];
        if (data.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: Text("لا توجد كتب في هذه الفئة")),
          );
        }

        // Convert CachedRead -> Read
        final List<Read> reads = data.map((cached) {
          BookCategory? catEnum;
          try {
            if (cached.category != null) {
              catEnum = BookCategory.values.firstWhere(
                (e) => e.name == cached.category,
                orElse: () => BookCategory.OTHER,
              );
            }
          } catch (_) {}

          return Read(
            id: cached.id,
            title: cached.title,
            description: cached.description,
            thumbnailUrl: cached.thumbnailUrl,
            authorName: cached.authorName,
            category: catEnum,
          );
        }).toList();

        return Center(child: _gridOfBooks(reads));
      },
    );
  }

  // ------------------------------------------------
  // SEARCH RESULTS
  // ------------------------------------------------
  Widget _buildSearchResults(Future<List<Read>>? future) {
    if (future == null) return const SizedBox();

    return FutureBuilder<List<Read>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final data = snapshot.data ?? [];
        if (data.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text("لا توجد نتائج للبحث"),
          );
        }

        return _gridOfBooks(data);
      },
    );
  }

  // ------------------------------------------------
  // DEFAULT MODE → BOOK SECTIONS
  // ------------------------------------------------
  Widget _buildDefaultSections() {
    return Column(
      children: [
        BookSection(
            category: "تطوير الذات",
            categoryKey: "PERSONAL_GROWTH",
            booksFuture: personalGrowth),
        BookSection(
            category: "التاريخ", categoryKey: "HISTORY", booksFuture: history),
        BookSection(
            category: "العلوم", categoryKey: "SCIENCE", booksFuture: science),
        BookSection(
            category: "الخيال", categoryKey: "FICTION", booksFuture: fiction),
        BookSection(
            category: "التعليم",
            categoryKey: "EDUCATION",
            booksFuture: education),
        BookSection(category: "الفن", categoryKey: "ART", booksFuture: art),
        BookSection(
            category: "السيرة الذاتية",
            categoryKey: "BIOGRAPHY",
            booksFuture: biography),
        BookSection(
            category: "التكنولوجيا",
            categoryKey: "TECHNOLOGY",
            booksFuture: technology),
        BookSection(
            category: "الأعمال",
            categoryKey: "BUSINESS",
            booksFuture: business),
        BookSection(category: "أخرى", categoryKey: "OTHER", booksFuture: other),
      ],
    );
  }

  // ------------------------------------------------
  // BOOK GRID (final Widget used for search/category)
  // ------------------------------------------------
  Widget _gridOfBooks(List<Read> books) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: books.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 140 / 240,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          return BookCard(read: books[index]);
        },
      ),
    );
  }
}
