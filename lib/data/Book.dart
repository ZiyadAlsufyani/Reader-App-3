class Book {
  final String bookID;
  final String title;
  final String author;
  final String imagePath;
  final String description;
  final List<String> categories;
  final double rating;

  Book({
    required this.bookID,
    required this.title,
    required this.author,
    required this.imagePath,
    required this.description,
    required this.categories,
    required this.rating,
  });
}

final List<Book> books = [
  Book(
    bookID: '1',
    title: 'صورة دوريان غراي',
    author: 'أوسكار وايلد',
    imagePath: 'assets/illustrations/introduction.png',
    description:
        'رواية كلاسيكية تتناول مفاهيم الجمال والفساد الأخلاقي، حيث يبيع دوريان روحه في سبيل الحفاظ على شبابه الأبدي.',
    categories: ['كلاسيكيات', 'رواية فلسفية', 'أدب إنجليزي'],
    rating: 4.6,
  ),
  Book(
    bookID: '2',
    title: '١٩٨٤',
    author: 'جورج أورويل',
    imagePath: 'assets/illustrations/introduction.png',
    description:
        'رواية ديستوبية تستعرض مستقبلاً مظلمًا تتحكم فيه الحكومة بكل تفاصيل الحياة، حيث لا مكان للحرية أو التفكير المستقل.',
    categories: ['ديستوبيا', 'سياسة', 'خيال علمي'],
    rating: 4.8,
  ),
  Book(
    bookID: '3',
    title: 'موبي ديك',
    author: 'هيرمان ميلفيل',
    imagePath: 'assets/illustrations/introduction.png',
    description:
        'قصة ملحمية عن الانتقام والقدر، يتتبع القبطان إيهاب الحوت الأبيض في رحلة مميتة في أعماق المحيط.',
    categories: ['مغامرات', 'أدب أمريكي', 'كلاسيكيات'],
    rating: 4.2,
  ),
];
