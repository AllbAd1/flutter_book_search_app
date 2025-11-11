import 'dart:convert';

import 'package:flutter_book_search_app/data/model/book.dart';
import 'package:http/http.dart';

class BookRepository {
  Future<List<Book>> searchBooks(String query) async{
    final client = Client();
    final response = await client.get(
      Uri.parse('https://openapi.naver.com/v1/search/book.json?query=$query'),
      headers: {
        'X-Naver-Client-Id' : '6KCWrvoFa0Pysk3q_p66',
        'X-Naver-Client-Secret' : 'A9XqkevRQf',
      }
    );
    // Get 요청 시 성공 => 200
    // 응답코드가 200 일때
    // body 데이터를 jsonDecode 함수 사용해서 map으로 바꾼 후 list<Book> 로 반환
    if(response.statusCode == 200){
      Map<String, dynamic> map = jsonDecode(response.body);
      final items = List.from(map['items']);
      final iterable = items.map((e) {
        return Book.fromJson(e);
      });
      final list =  iterable.toList();
      return list;
    } 
    return [];
    // 빈 리스트 반환 해주도록 하겠습니다
    response.body;
    response.statusCode;
  }
}
