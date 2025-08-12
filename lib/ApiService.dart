import 'dart:convert';

import 'package:resume_modifier/resume.dart';
import 'package:http/http.dart' as http;
class ApiService
{
  final String BASE_URL="https://expressjs-api-resume-random.onrender.com/resume?name=insert-your-name-here";
  Future<Resume?> fetchResume() async
  {
    final response=await http.get(Uri.parse(BASE_URL));
    if(response.statusCode ==200)
      {
        print(response.body);
        return Resume.fromJson(jsonDecode(response.body)as Map<String,dynamic>);
      }
    else
      {
        throw Exception('Failed To Load');
      }
  }
}