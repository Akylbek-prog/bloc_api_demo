import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiRepository {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<dynamic>> fetchPosts() async {
    final url = '$baseUrl/posts';
    print('>>> [ApiRepository] Запрос: $url');
    try {
      final uri = Uri.parse(url);
      final response = await http.get(
          uri,
        headers: {
          'User-Agent': 'FlutterApp/1.0',
          'Accept': 'application/json',
        },
      );
      print('>>> [ApiRepository] Статус: ${response.statusCode}');
      print('>>> [ApiRepository] Ответ (первые 200 символов): '
          '${response.body.substring(0, response.body.length > 200 ? 200 : response.body.length)}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is List) {
          print('>>> [ApiRepository] Успех: получен список длиной ${data.length}');
          return data;
        } else {
          throw Exception('Ожидался List, но пришёл ${data.runtimeType}');
        }
      } else {
        throw Exception(
          'HTTP ${response.statusCode}: ${response.reasonPhrase ?? ''}',
        );
      }
    } on SocketException catch (e) {
      throw Exception('Нет соединения с интернетом: $e');
    } catch (e) {
      throw Exception('Ошибка при загрузке: $e');
    }
  }
}
