import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pintrst/core/network/dio_provider.dart';
import '../domain/pin_model.dart';
import 'dart:math';

final pinRepositoryProvider = Provider<PinRepository>((ref) {
  return PinRepository(ref.watch(dioProvider));
});

class PinRepository {
  final Dio _dio;

  PinRepository(this._dio);

  Future<List<Pin>> fetchCurated(int page) async {
    try {
      final response = await _dio.get('curated', queryParameters: {
        'page': page,
        'per_page': 20,
      });
      final List data = response.data['photos'];
      return data.map((e) => Pin.fromJson(e)).toList();
    } catch (e) {
      // Fallback for demo when API Key is invalid or rate limited
      print('API Error (Likely Auth), using Mock Data: $e');
      return _generateMockPins(page);
    }
  }

  List<Pin> _generateMockPins(int page) {
    final random = Random(page);
    return List.generate(20, (index) {
      final id = page * 100 + index;
      final width = 400; // Fixed width for request, but logic handles aspect ratio
      final aspectRatio = 0.5 + random.nextDouble(); // 0.5 to 1.5
      final height = (width / aspectRatio).round();
      
      return Pin(
        id: id,
        width: width,
        height: height,
        url: 'https://picsum.photos/id/$id/400/$height', // Using ID to get consistent images
        photographer: 'Mock Artist',
        imageUrl: 'https://picsum.photos/id/${(id % 100) + 1}/400/$height', 
        alt: 'Abstract Art $id',
      );
    });
  }
}
