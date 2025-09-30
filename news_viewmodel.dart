import 'dart:convert';
import 'package:calculator/model/news_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class NewsProvider extends ChangeNotifier {
  List<Article> articles = [];
  bool isLoading = true;

  Future<void> fetchData() async {
    const String apiKey = "06a038adcb9242e8ae2971264b3770ce";
    final String url =
        "https://newsapi.org/v2/everything?q=india&apiKey=$apiKey";

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        articles = (data["articles"] as List)
            .map((e) => Article.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        debugPrint("Failed with status: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}
