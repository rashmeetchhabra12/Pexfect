import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/api_keys.dart';

final dioProvider = Provider<Dio>((ref) {
  final apiKey = pexelsApiKey;
  return Dio(BaseOptions(
    baseUrl: 'https://api.pexels.com/v1/',
    headers: {
      if (apiKey.isNotEmpty) 'Authorization': apiKey,
    },
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));
});
