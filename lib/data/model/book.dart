
  /*
  {
      "title": "Schurkenliebe (Eine Lesbische Romanze)",
      "link": "https://search.shopping.naver.com/book/catalog/55749320859",
      "image": "https://shopping-phinf.pstatic.net/main_5574932/55749320859.20250711202230.jpg",
      "author": "",
      "discount": "56940",
      "publisher": "H. HARRY",
      "pubdate": "20250708",
      "isbn": "9798231458271",
      "description": "Schurkenliebe: Eine Lesbische Romanze von H. HARRY ist ein fesselnder Roman voller Spannung, Leidenschaft und verbotener Gefuhle.Wenn Liebe auf Gefahr trifft, entstehen Momente, die alles verandern. Diese Geschichte zieht Leser*innen in eine intensive Verbindung zwischen zwei Frauen, die in einer Welt voller Geheimnisse und moralischer Konflikte zueinanderfinden."
    }
    */
class Book {
  final String title;
  final String link;
  final String image;
  final String author;
  final String discount;
  final String publisher;
  final String pubdate;
  final String isbn;
  final String description;

  Book({
    required this.title,
    required this.link,
    required this.image,
    required this.author,
    required this.discount,
    required this.publisher,
    required this.pubdate,
    required this.isbn,
    required this.description,
  });

  Book.fromJson(Map<String, dynamic> map) : this(
    title: map['title'],
    link: map['link'],
    image: map['image'],
    author: map['author'],
    discount: map['discount'],
    publisher: map['publisher'],
    pubdate: map['pubdate'],
    isbn: map['isbn'],
    description: map['description'],
  );

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'link': link,
      'image': image,
      'author': author,
      'discount': discount,
      'publisher': publisher,
      'pubdate': pubdate,
      'isbn': isbn,
      'description': description,
    };
  }

  }




