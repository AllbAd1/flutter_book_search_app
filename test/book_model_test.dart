import 'dart:convert';

import 'package:flutter_book_search_app/data/model/book.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Book model test', () {
    String dummyData = """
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
""";
  Map<String, dynamic> map = jsonDecode(dummyData);

  Book book = Book.fromJson(map);
  expect(book.discount, '56940');
  print(book.toJson());
  });
}
